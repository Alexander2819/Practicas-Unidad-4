; Nombre: Alexander Gonzalez Can
; Docente: Jose Luis Medina Jimenez
; Materia: Lenguajes de Interfaz
; Horario: 10 - 11
; Descripcion: Practica sobre posicionamiento del cursor (Gotoxy) y configuracion de colores de texto y fondo con Irvine32.

INCLUDE Irvine32.inc

.data
    msgTitulo BYTE "Practica 1: Mover Cursor y Color", 0
    msgTexto  BYTE "Texto posicionado y coloreado en consola", 0

.code
main PROC
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr

    mov dl, 10
    mov dh, 5
    call Gotoxy
    mov eax, lightCyan + (black * 16)
    call SetTextColor
    mov edx, OFFSET msgTitulo
    call WriteString

    mov dl, 10
    mov dh, 7
    call Gotoxy
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov edx, OFFSET msgTexto
    call WriteString

    mov eax, lightGray + (black * 16)
    call SetTextColor
    call Crlf
    call Crlf

    exit
main ENDP

END main
