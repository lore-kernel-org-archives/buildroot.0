Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A329606A336
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UdEut3dY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P5p0qWb0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E67848084A;
	Fri, 25 Dec 2026 16:28:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZkptmTbyuo0k; Fri, 25 Dec 2026 16:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 16B2580980
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216087;
	b=hiNC+feq5mjK4hUNI/A5PhrWXj1oDltowwj7XugqZhEFqUUFSZ5kTKFtsGCAqUGnJAqT
	 di2pEJFLUr8xv+6uxbjFf57OzYx5b8C0Lovbrv2DTACylyOJiXiZSJmK+TVqJEzMLNS4u
	 k4BdRMbmSLOfFiHc9WpCmeAVdLjhyY+BxKP8oo7UYdMlUlbbJ7JeXttdnv7jp8vtSszTW
	 tmMINlT2EvSyvg4tO+fLryNC/mx4YPbynl/m/9Blejvwx3jOnfcNtDrValrzIElzMDkWy
	 K/8RB5MYugH3xTkVVIFC+UuMfRzhzxYyPiXVIm16NbInqbUjRLSyxqw7PNdBNBmkumA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:MIME-Version:To:Date:Message-ID:X-CMAE-Envelope:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3RyL9NbaC7/2gZ/R0ayufgz92XT65FQsju81m+uvF7s=;
	b=iR9Wnnc9/+UPrO/mu7WZCxiKAPQgGERkXay2F8oGkQ8tFRiQGkjGTnhlIXnbu8/GNrS4
	 2JWWrVmDveINI37dkRwkTmzBl+xLjxjmpP1uNFe5KUHhleY1yE8qmZNt75gINwxMJ+hwX
	 w7NERLOs4jTrNNmNR9Lm47JlDQSPtpUBWg3V2Rt6/l0Fg/k1OIHUNsB5smvB/mG05Czfy
	 xHKN9lcTBioAQAQySEt0E4ZgFL5Ynm37JEaZOzgv+YZDgUHbS0h+mNOl2EitpoH05iyy0
	 uYwI6J2WvzZ+DhLzqFTGlhU3XgBOxldU7tdO43So6H9/LF5F3RVmwvlVjp8jsDC60zA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=P5p0qWb0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216087;
	bh=3RyL9NbaC7/2gZ/R0ayufgz92XT65FQsju81m+uvF7s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=UdEut3dY+nhLhBpkD1IxLvU0tqv5/Hap+spBAm+8gWlMZUURIZ2WZVAnaJ6ejFJpY
	 oeImcd+rlMSTz2lmYSMAZh0tESpqIdbTRo9FPHiDm3GUt4ZHxxd/JPm8p5JCitK23k
	 1s8OH+czZzxEQwG3BWABEUbWYUHowahD5YL3oRqxtebJndVOJ5yrBieN+w0CwPWy9c
	 yjK5deUjMIlAD1Xj4Z1yV5BGiFHD6H98Ch49avr8vI5QPfVSLXUQOEOLuqZ5dynScH
	 CVq9T5Wt92nhzJKUIPuQVBDNVTxR695mlJ4+sVoKahhoQo1fo62D7dndqQvz9rpEbK
	 O9HzShsK7zXEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16B2580980;
	Fri, 25 Dec 2026 16:28:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 439903C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28F4B80AD0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H0AM6xWqMvEu for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:28:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0947980A49
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=P5p0qWb0
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0947980A49
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:28:02 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h89AxronmLOpzh89AxrM1i; Fri, 25 Dec 2026 17:28:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798216080; bh=R9zkrpN6cuVlDkA7/TfaVJPVC7dhPgFwzkMO7eRZBF0=;
 h=From:Subject:MIME-Version:Content-Type:To:Date;
 b=P5p0qWb0+Znema2hTctBaw5300903iDvZ1+RvwXu90a2YBFaHEeKlbq26r8bMIeVx
 U4QWII9lc8nD2lwyVO/1x6tSR748H71h09kb2THtOuLqnRmo5NiPVAxKv/l3g+SW0p
 GSJq9ZE+dxfwbRNIKO/pHSpX5OoVWK6l5mJtkxMUN0gAOIZoX3GGHRVa3nGDxdWTgV
 fCack8WhWb2HlXDxiGGu8o1yGJHXWvs8NLxTm8VRDSJ4oaX0g0IR3BIvbkuL8rumOG
 m9JuflrxoGTMRDlZfHCQiMPqwqvV/kPAra1vwgYdYlRB+1bKazE/B1JXYBlr3V9nCg
 rYykcAPUlUlAA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 17:27:31 +0100
Message-ID: <179821605125.2553928.1711242401923636066@benettiengineering.com>
X-CMAE-Envelope: MS4xfFzDzaowz38u49TRUG/+Z72+vmJr1GDx+XrZlpMG97vXWueBHcoms0Mfw6obDJabaLUFXZgrrm0ZmjDNxEMfWgUMKFg14S4QR3XYO/OMuTIpSoyq2tFS
 bM0U2NSYO6NrmJmCjK813ixI9OPd663KNX61XIZxVScRlb3FamMFbDNEymfZAxJ7+O2CorvASLXrn+d3xmCW6YeW2RgN5sYk06Zqe9ivGaFayVquFtxOEhjy
 UVQzNxjYKX9M2i7+PNOaQkhG5Nv/6DXpZM4gVPmMugpxrCcizs7lRZV51lgR4tsUL+O8TkOncrjLgECMX5y2zjQjlSGgyPpf+QsYEY3GWRlL602bRsdUPbPx
 EX6CVwZ2vS0QYvk/Hzus2GIuyGjuv9A/3E+aQk+sxfNMn4/uWfo=
Subject: [Buildroot] [PATCH v3 0/2] Update package/rpi-rgb-led-matrix
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Grzegorz Blach <grzegorz@blach.pl>,
 =?utf-8?q?J=2E_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBpcyBhbiB1cGRhdGUgb2YgdGhlIHNlcmllcyBmcm9tIEouIE5ldXNjaMOkZmVyLCB3aG8g
aXMgbm90IHdvcmtpbmcgb24KaXQgYW55bW9yZSBhbmQgaXMgZmluZSB3aXRoIHNvbWVvbmUgZWxz
ZSB0YWtpbmcgaXQgb3ZlcjoKaHR0cHM6Ly9wYXRjaHdvcmsuYnVpbGRyb290Lm9yZy9wcm9qZWN0
L2J1aWxkcm9vdC9saXN0Lz9zZXJpZXM9ODAKCkl0IGJyaW5ncyBycGktcmdiLWxlZC1tYXRyaXgg
YW5kIHB5dGhvbi1yZ2JtYXRyaXggdXAgdG8gZGF0ZS4KcHl0aG9uLXJnYm1hdHJpeCBub3cgbmVl
ZHMgdGhlIGxpYkltYWdpbmcgaGVhZGVycyBvZiBweXRob24tcGlsbG93LCBzbyB0aGUKZmlyc3Qg
cGF0Y2ggaW5zdGFsbHMgdGhlbS4KClRlc3RlZCB3aXRoOgotIHRlc3QtcGtnIHdpdGggcHl0aG9u
LXJnYm1hdHJpeCBvbiBib290bGluLWFybXY3LWdsaWJjICh3aXRoIGFuZCB3aXRob3V0CiAgcGVy
LXBhY2thZ2UgZGlyZWN0b3JpZXMpLCBib290bGluLWFybXY3LW11c2wgYW5kIGJvb3RsaW4tYWFy
Y2g2NC1nbGliYwotIHRlc3QtcGtnIHdpdGggcHl0aG9uLXBpbGxvdyBhbG9uZSBvbiBib290bGlu
LXg4Ni02NC1tdXNsCi0gYSBib290IGluIFFFTVUgd2l0aCBhIGJvb3RsaW4gQVJNIGdsaWJjIHRv
b2xjaGFpbjogcmdibWF0cml4IGlzCiAgaW1wb3J0ZWQgYW5kIGl0cyBnZXRfaW1hZ2UzMigpIHJl
dHVybnMgdGhlIHJpZ2h0IHBpeGVsIG9mIGEgUGlsbG93IGltYWdlCgpOb3QgdGVzdGVkIG9uIGEg
TEVEIHBhbmVsLgoKVGhlIHZlcnNpb24gaXMgdGhlIHNhbWUgYXMgaW4gdjIuIEluIEZlYnJ1YXJ5
IDIwMjYgdXBzdHJlYW0gcmVwbGFjZWQKc2V0dXAucHkgd2l0aCBzY2lraXQtYnVpbGQtY29yZSwg
d2hpY2ggaXMgbm90IHBhY2thZ2VkIGluIEJ1aWxkcm9vdCB5ZXQuCgpDaGFuZ2VzIGluIHYzOgot
IHJlYmFzZSBvbiBtYXN0ZXIsIHdpdGggcHl0aG9uLXBpbGxvdyAxMy4wLjAKLSBpbnN0YWxsIHRo
ZSBoZWFkZXJzIHRvIHVzci9pbmNsdWRlL2xpYkltYWdpbmcgaW5zdGVhZCBvZiB1c3IvaW5jbHVk
ZSwKICBhbmQgYWRkIHRoYXQgcGF0aCBpbiBweXRob24tcmdibWF0cml4Ci0gZml4IGEgdHlwbyBp
biB0aGUgc2Vjb25kIGNvbW1pdCBsb2cKCkouIE5ldXNjaMOkZmVyICgyKToKICBwYWNrYWdlL3B5
dGhvbi1waWxsb3c6IGluc3RhbGwgbGliSW1hZ2luZyBoZWFkZXJzCiAgcGFja2FnZS9ycGktcmdi
LWxlZC1tYXRyaXg6IHVwZGF0ZSB0byBsYXRlc3QgZ2l0IHZlcnNpb24gKDIwMjUtMTItMjIpCgog
cGFja2FnZS9weXRob24tcGlsbG93L3B5dGhvbi1waWxsb3cubWsgICAgICAgICAgICAgfCAxMCAr
KysrKysrKysrCiBwYWNrYWdlL3B5dGhvbi1yZ2JtYXRyaXgvQ29uZmlnLmluICAgICAgICAgICAg
ICAgICB8ICAxICsKIHBhY2thZ2UvcHl0aG9uLXJnYm1hdHJpeC9weXRob24tcmdibWF0cml4Lmhh
c2ggICAgIHwgIDIgKy0KIHBhY2thZ2UvcHl0aG9uLXJnYm1hdHJpeC9weXRob24tcmdibWF0cml4
Lm1rICAgICAgIHwgIDYgKysrKy0tCiBwYWNrYWdlL3JwaS1yZ2ItbGVkLW1hdHJpeC9ycGktcmdi
LWxlZC1tYXRyaXguaGFzaCB8ICAyICstCiBwYWNrYWdlL3JwaS1yZ2ItbGVkLW1hdHJpeC9ycGkt
cmdiLWxlZC1tYXRyaXgubWsgICB8ICAyICstCiA2IGZpbGVzIGNoYW5nZWQsIDE4IGluc2VydGlv
bnMoKyksIDUgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDc5OGJiNzA5MDk2OGY3M2U1ZmMz
YzM4YjA1ZTVmYjQ0MjUxNGU4ZjUKLS0gCjIuNDcuMwoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290
QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGlu
Zm8vYnVpbGRyb290Cg==
