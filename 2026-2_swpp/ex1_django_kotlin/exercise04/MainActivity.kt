// MainActivity.kt
package com.example.myapplication

import android.annotation.SuppressLint
import android.os.Bundle
import android.widget.*
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.example.myapplication.ui.theme.ApiClient
import com.example.myapplication.ui.theme.HeroRequest
import kotlinx.coroutines.launch

class MainActivity : AppCompatActivity() {
    @SuppressLint("SetTextI18n")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        val etName = findViewById<EditText>(R.id.etName)
        val etAge = findViewById<EditText>(R.id.etAge)
        val etScore = findViewById<EditText>(R.id.etScore)
        val btnAdd = findViewById<Button>(R.id.btnAddHero)
        val btnCount = findViewById<Button>(R.id.btnSeeCount)
        val tvResult = findViewById<TextView>(R.id.tvResult)

        btnAdd.setOnClickListener {
            val name = etName.text.toString().trim()
            val age = etAge.text.toString().toIntOrNull()
            val score = etScore.text.toString().toIntOrNull()
            if (name.isEmpty() || age == null || score == null) {
                Toast.makeText(this, "Fill all fields correctly", Toast.LENGTH_SHORT).show()
                return@setOnClickListener
            }
            lifecycleScope.launch {
                btnAdd.isEnabled = false
                try {
                    val response = ApiClient.api.createHero(HeroRequest(name, age, score))
                    if (response.ok) {
                        tvResult.text = "Added $name to the DB!"
                        etName.text.clear()
                        etAge.text.clear()
                        etScore.text.clear()
                    } else {
                        tvResult.text = "Server rejected the hero."
                    }
                } catch (e: Exception) {
                    tvResult.text = "Failed to add hero: ${e.message}"
                } finally {
                    btnAdd.isEnabled = true
                }
            }
        }

        btnCount.setOnClickListener {
            lifecycleScope.launch {
                btnCount.isEnabled = false
                try {
                    val response = ApiClient.api.getCount()
                    tvResult.text = "There are ${response.count} heroes in the DB!"
                } catch (e: Exception) {
                    tvResult.text = "Failed to get count: ${e.message}"
                } finally {
                    btnCount.isEnabled = true
                }

            }
        }
    }
}