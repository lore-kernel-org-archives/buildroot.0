Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E7B606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s1OmLeR3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gpI6kjXz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AAC6605E1;
	Sun,  6 Dec 2026 15:19:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EKGUzhyozNhD; Sun,  6 Dec 2026 15:19:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 92C7760698
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570344;
	b=Nj9JkkvWGPpx9Ax3bt5eOsrzanxQcaWKA7u/HEqu2+gioJ6DwooX2Ab6Pk+TeIIbLzfe
	 3mIm+tB9Xyv4d9a6YI9jLY0a8I+8BE3OagKcrrFHVYndt2QqZUxRUEu2Aimj1GU9xlBuo
	 dkpRQaUHzRrkUh5VeYOjlnDfQiPQyY071KAx0qN+f6qBbjKBWVTaNPrNX5Z3L6feJJfpe
	 Z7mRqAzN8aJn0LcfWQKE1LXo453WgVAhYjaWcp7QR8GRuPQ93DW+T7Qnuoe4s4ZBtTiy1
	 Q5m0+AMe5JiPCuQcNSW5VtCgauMcwBlMKLQcZtg0PQ0zNYek2BQ1wvkfEiZUSo7HReA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZGOTobDy6p5FeJVP5FPjmKFpYecI3hLnctaWA7u6y8g=;
	b=p5IQ9SP7FKri09o8zXr2AFffR0nncPxnic6hldkqWxDpiNLbDY/0/Wfm5OugeN/KamE2
	 dWPQETHUw/x+prsk5pru8b7Wwltzdv+JrE5l3ijbY5vHvu9N/6Ka5OxPOqHxlnHZKzCJf
	 bPlMWp548uKK5iNKDFOIGYFp6rv8NVTrzX/AVGQpeHqfX6k2MkEFNxb9zTlWuK6WeOiI2
	 ZS9OWzqFw3jsDPLwo2RhFVNsmLO1Ke47AQoiIwtejpiqq53uynXQCUvLe+vWfsYaH0yyi
	 KlR6j8ksq9UngL4jzSOcELrLTHxFvVfMR6i2Yi76U6RsYy8TAN4wN5bDQPLgTXUCEtw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570344;
	bh=ZGOTobDy6p5FeJVP5FPjmKFpYecI3hLnctaWA7u6y8g=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=s1OmLeR3xPr33y+Dvh4897lTT1PhKY8XkEwCNlsKnvw0TNh9n+SE4G39gdg8JUWf1
	 /UwlkY/dgJmDetMNnuBPlCqWvSdH467OI7Ei6PW5yw4U57lm3yIPfmlOcjmbPGzrYK
	 gvq5LX2pGENecSpaE1ooTZy9d6ZhiEDoJyeEMvnC3DBHBOQXGuaE5Sh0r+gHhrPdh9
	 fd8DsGZkEXOiweyhIo3axSJj/e4US2BUaHC4sn8pr6J+WqLc+7xDf7rp5rv6eUX1ar
	 H4YbYPxopPm7z2ISOHzyILEzE+TMNZllXsxkCpQW55GBljx9avIU8/QWRGLrzUgZYA
	 chXcB6QwJZFaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92C7760698;
	Sun,  6 Dec 2026 15:19:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C7BE76B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21E9880F9E
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z1513LF2Dpkb for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C115480FA4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gpI6kjXz
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C115480FA4
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:19:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aE0wxucV3mE5TaE0xxh95u; Sun, 06 Dec 2026 16:18:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570339; bh=fWR8QqZ6xJIFJmu/LaIqTI4+A4efjwen1Y243enarpE=;
 h=From:To:Subject:Date:MIME-Version;
 b=gpI6kjXzQo3TwBYNnwB+lgXWt0paoDPmGE+pjgsi/7rhXV7pUTvJC6a47UQUuNs0s
 +t3Vh7RO3XEN1EyyHBioNxokGjn6B7iht57hG66AXRW0OggzEaI4t/xZwl8XDYasQK
 YZav4LLG7IB4rT+dRCtPYQ31LUyqlOHQZh7nTriVSuJQkm1JhUv1NWYbhnsFymDKrd
 uv63umY93PdiKXZFS0L5pVXH94IJH7wSJebJLmbS8uDKgj2VlVROgtL8GzL7XnjsoM
 udbu/62vX3s2WjmNby7RQW7NqWF2zEwyRslXi0OKWTN/yl7X+pawVP+/d7aaM/L8fC
 eeW9rMoUwPC1g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:18:55 +0100
Message-ID: <20261206151858.3237880-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151858.3237880-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151858.3237880-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNytYqQIg1+USyXY62kCaRFGY89aupAzLn1xDfv53qhT8Ko9UWWoQeoC9CTBkbq5QVmrboF5ZN5toFTTfrmGuK+a/mBlEMPyGapB5juKI8r/rq7jIL9B
 rojcsh/ayGqu8d5kqwHS+0dTUqAkMsZK7Lz8mXLpScEToNPxlXeHzmuYlRK6bf5/EkXI/eF8UkD4LDR27UFqh7Dd8sCjEjfjQ0VaMncJa8fA5P2i2ZfB6xBg
 KeKQZD6FlRsTerDhMZf+7N2IrNgmd5+XM+O0X+cjVBJhzQzMnpKd9U6t0jrCLy0ayfg6XqAJIu5zBu9e6pSpMYuccvHc5vAVTuKJHUvvvinnav5nlzMiCNXq
 PXBUp5FcDuesvR3MmHM6E8uMNQC8Gpt4e/Go6bwEKYAc5/KFWnF7Y9l/eCVoVrh+5PnyXSkSvnidOuaAFJmZl2y5jEp9j9XalyWHXIoD8HZivDemdQacz4LU
 tWC5IlYGlpSdZiT9Ox5vZH3G0LxLT+zT0deAI91oeh0JzCJ6yf7XyDB7lCPtX5FgiA+VJ/nVxBSymQrlHFUMuVgF0GxCk8WfAFShC8AsSayv58ArCm7Bhy7g
 +hAq7QXDrshtCoke0mc9MJVHwvNd6Snv7Xd10gAJbCqvki4h2BEylDkD9zNLK9dF3INM0tz+2L8f0QRSdCczb/eqKXDvUcZwyzqUrQeJuB9oZ2toCEhJITVZ
 R2ctmMjGk427tLJPNbvT3ymX3pBT9B5xTcPJwRb4rMdBHykQO+raYB8tukEBZi5Gi/pGtz/DSnnOxCnEX2h1hHmovLzyfDGin+u8J7Wyq8ILvQ7N1mlrcQf5
 WKL+bPmJrBlwgVDTx48Klq3QlpYLAiQwEk80opCt2iqzDeTjHmjMCyx1DKnttn+iCmMscHR16gqysv+5lJ82fqbrLM/qcRhQrfAk/9EO7d25MJuvzHNrrGdj
 TZA8fbQIhdoGuF+fqgpA6vOzvk5TVzKfYWuGWH8Ouk35ywMI9/rVy4RlZ9JErRt/wQdD4KNibjY9S2Ifa4zcXWzJJse5ztlqqXAI/y5YM56mQx/XolbwbsYm
 aGHlR1QlUZs5o9b38/LbyqMCCwNMVb4aRDiEYmB9vX6WgJYi0KjrA9fpffZK0sDQjvQXVlw7P23WykXUlhilNH+9+N6jUfn4Ao2UC7hm0MVXqPI7rPNHIZxb
Subject: [Buildroot] [PATCH 41/45] board/phyxbe/tess: use IEC units in
 genimage.cfg comments
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

K, M and G are multiples of 1024 in genimage, while MB and KB usually are
multiples of 1000. Use the IEC units in comments to avoid confusion.

Only comments are modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/phyxbe/tess/genimage.cfg | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/board/phyxbe/tess/genimage.cfg b/board/phyxbe/tess/genimage.cfg
index f4d91abff5..ca45d19643 100644
--- a/board/phyxbe/tess/genimage.cfg
+++ b/board/phyxbe/tess/genimage.cfg
@@ -12,7 +12,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-sunxi-with-spl.bin"
 		offset = 8K
-		size = 1016K # 1MB - 8KB
+		size = 1016K # 1MiB - 8KiB
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
