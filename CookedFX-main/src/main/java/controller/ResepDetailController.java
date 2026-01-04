package controller;

import cooked.App;
import cooked.Resep;
import java.io.File;
import java.io.IOException;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.stage.Stage;

public class ResepDetailController {

    @FXML private ImageView imgResepHeader;
    @FXML private Label lblJudulHeader;
    @FXML private Label lblPenulis;
    @FXML private Label lblLikeCount;
    @FXML private Label lblDeskripsi;
    @FXML private Label lblBahan;
    @FXML private Label lblLangkah;
    @FXML private Button btnLike;
    @FXML private Button btnKembali;

    public void initialize() {
        
        if (App.resepDetail != null) {
            tampilkanData(App.resepDetail);
        }
    }

    
    public void setResep(Resep resep) {
        App.resepDetail = resep; 
        tampilkanData(resep);     
    }

   
    private void tampilkanData(Resep resep) {
        if (resep != null) {
            lblJudulHeader.setText(resep.getJudul());
            
            String penulis = (resep.getPenulis() != null) ? resep.getPenulis() : "Chef User";
            lblPenulis.setText("by " + penulis);
            
            lblDeskripsi.setText(resep.getDeskripsi());
            lblBahan.setText(resep.getBahan());
            lblLangkah.setText(resep.getLangkah());
            lblLikeCount.setText("❤ " + resep.getJumlahLike() + " Like");
            
            
            try {
                if (resep.getGambarFilename() != null && !resep.getGambarFilename().isEmpty()) {
                    String path = "C:\\CookedUploads\\" + resep.getGambarFilename();
                    File fileGambar = new File(path);
                    if (fileGambar.exists()) {
                        imgResepHeader.setImage(new Image(fileGambar.toURI().toString()));
                    } else {
                      
                        imgResepHeader.setImage(new Image(getClass().getResource("/cooked/bg_baru.png").toExternalForm()));
                    }
                }
            } catch (Exception e) {
                System.out.println("Gagal load gambar: " + e.getMessage());
            }
        }
    }

    @FXML
    private void handleBack(ActionEvent event) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/cooked/beranda.fxml"));
            Parent root = loader.load();
            
            Stage stage = (Stage) lblJudulHeader.getScene().getWindow();
            stage.setScene(new Scene(root));
            stage.setMaximized(true);
            stage.show();
            
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}