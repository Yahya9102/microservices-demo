package main

import "github.com/gin-gonic/gin"

func main() {

	r := gin.Default()

	r.GET("/data", func(ctx *gin.Context) {

		ctx.JSON(200, gin.H{
			"service": "service3",
			"message": "Hello from service 3",
		})
	})

	r.Run(":8083")
}