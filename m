Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A41606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D9XlcifB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QettQPKj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E2B160631;
	Sat, 26 Dec 2026 16:39:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R6dKhTwv6QVD; Sat, 26 Dec 2026 16:39:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9E87860656
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303166;
	b=dutY+df/rbJMeNbbKkusikkBfjFDrMmDhc0jy12fLgVE90lm11i5xsqUt+1mxGUBh0RB
	 oajWkuoXztXy44Omedbhrcbky17zJH9WhsJQopm43N2mWv1eAL59fWBQVTs9GRkVpXJd3
	 Y88EF9To2ESaxAT1oTPs8UImJTVVd5lW/qIH28UmFKZTqllitzOASykYHVafoetPMSjR6
	 4aQRNCMngqu9leVP3Kp4G0V6U04XglHQtUR+97cGnId4LlAz5pZ1k3GpKzWk0EuzqejAz
	 zxz20S94q7VSrqAnuks286Jl+F3AAsR0DRCEZsPzFM0QUQcnDtUHeUEN1AnUw3eLSyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=v+RwvvSc1rPlzFvvZQJjjf2UIDYhXwS18dkpbc9kpg8=;
	b=Rmkbq8yU0iIJ5oIRt7Nl+ZuAbgxXE8RrBQXv1Jw6DM1TwIKz0hIKnBup08sPFV64hh+J
	 J/9ouFE3V1t/1pM8vJjKUE/m0WASpm6zEYT4mBC5FZKTr7Q7AB358x1FfR0WGwTAbeU0j
	 S37glXV3MgdK3Ly2YaJazf+n1pd5Q8XqAfjHBozXPIuIMMGGfQyCitGu0oxiSvY6Nvn2n
	 GN7KeRnjAZtPnJ5YnQQYoR1kZ4DKGxnmxKqU98LSSx0ExLUZjk+RkVEVuOznYuuzDNuqh
	 1A4YuK8ErKS2HtYryMFTllNgVC9WFFOmiyEL67Hh2+3ouTIH2jrVlplTUOzsIYp+BfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303166;
	bh=v+RwvvSc1rPlzFvvZQJjjf2UIDYhXwS18dkpbc9kpg8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=D9XlcifB+uHtiDkBvGjm58Gd5iB0GxruvbPlpl8S5VsHOWfkowZFOdVA+YEZ++JkY
	 B8MlRVzK4CcgJXqYcJ4hanu9c9vYAv0WodMmpSv8XREk8GN70FpDODViReDI2M8U0I
	 TmfbwYa8Q9OvxuDWQ4fAJ0C+xAOekJ0YRx7hn3yLIK5vjT2VdyBzSN+GseKGI9UyQ2
	 W1V38AnPPP8HG2KG29AYAkFMhG7oXFQqQwfWwgUptYN0GQA5yUsJc2RlKy7u/zPhAq
	 VrAkqOPksJbVbFWp0dGgcn15p17xZT4cAyeyE7Qn9My/GuVX69vhOEm9vP663UM1En
	 FpHl2Lu15fFQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E87860656;
	Sat, 26 Dec 2026 16:39:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E44F2266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CA5A740354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DtA9GyTl5gCV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E6B174063A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QettQPKj
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E6B174063A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so28858455e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303160; x=1798907960; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s5rXBSxsrWFJwAPt0qrza3cmPJLHsINwQn+D9/UgtJE=;
 b=QettQPKjuGUGVeFayBBht/ufIXpCnAnajec0l3+tY179rV7YDJaRhggjzg3m7WhHSu
 A95VvS81IiaPbBPIYs35FDKIHkIbo3BBOzf75V9Yp8786TFRvTJnT/28JY0vXqsG5r3L
 sKle7s1avwETa8ZiymA5zKuqw0ixbpRrEG8bjfHK08wEhzl3MvK4wU1HQHbFe1f8HoVf
 2rJBc/1+XdkYrfGOtyNjX+Z+2SEnD0TfVvHvxkxPyjQgYuSokSkB5CDYpW1O3riqFiCQ
 iqwrAsw7bq2VNgx4tq+i3edZ04Vv3g2BzZY5pWe/JU/LkrGrPNUeNZGBOJJweTWHNSKF
 T29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303160; x=1798907960;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s5rXBSxsrWFJwAPt0qrza3cmPJLHsINwQn+D9/UgtJE=;
 b=Z8x2kqTrDuhS5yFCudAymsIPwTusFusQ0B7ulg/mMR1gxtt7s6YZEfblGwx7Vu//s1
 k46g1Sh7d1QFRvevpgIRlVmjDSndgmxHQr39hFNAONpb+Pxs+ZUoNzs/Qe7FpsH0QBX5
 jD6Ad3H1sQ1wZzXsugALP2sWFnJ7WPJh1l2vnZFurz3v1qAhJjqf09qQka1MMH1DWGl+
 qwhsemsNT+wBbuO24c4ftvfjQsSkCOxhCU4S2H4ma2bp2j32ix3mLum9g7PvH95TSP7d
 6piVqb0I+tio0Nu8gXoUFqLxe+oCviRhd5cNQc5aW2O0ykga39b+H3GgQHjwo6zYbUbJ
 erAg==
X-Gm-Message-State: AB4q+uHvGyeR9pXMogJW+/3wiLqxNbN1gvW6cjzSDSMzNZ9UeixIAJF6
 epi1qUyyh68zJvKAtpuYdOqPjbrWo8CNg3KA5ttVGiT/4AY7/q+bAFwlD73AUfa7
X-Gm-Gg: AZFdTZeJhlzGosERmsaLgILB8F9qKu8DPgRxJHLjBt9Ntp02MsqAzFisVrC19OZdWgb
 SHmUIcI2X5lEoW9AXmCpGxGJ5LrxYpijpKKd8RVxFlRkZLS9/YEu5Z1pYyXbhout+n2mJlEyhnk
 0q4LcbDwQwBsr4AWRNaVnKqzVWRF/nfwQh1lihUUje70867IOTKdsGpEvFLz/Lv3ijGneZHAT7B
 QSfWfwt3vebKTZTAbTblUkrHy1Tyk2J8a0g4xBNhnoJ/0L2wmVH32zbcEomjHvbwQ7Eecgn1dcW
 lk0C3ibujNfGDgtez4P8wkAHjy8V9MtXAtVK3wt2gBjpiUbKJUZ+wkswHXE1lOH4rWnd6s2oWB0
 YHQVakxtkn0z2PwPnnLrDATt4BziQbd+8XJpuTsJUDgHqK7OPQqhf0qvqEg68TSO6ixgjcjsQVu
 MQl3o4IaCsTHQEKDBsvujyxnX+oCdDeAN4hVD6oG2Hzd8xds0zSTIAf/tNQWT+RZHIEgyWmc511
 AgCFtZC1ShTTaUqwTNUxLhK7yDex1yopdKumh0dGkM2JeCiLtgquoosHnsVIgXv63nzxK/pqYTU
 qESIXsrVkejOkTjoDZDfG1HTjD96FUWLZPS4BtEeWpE9Seonw7P8cMN+O8Cz3ZyY8OL7/SN5jQ=
 =
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id
 5b1f17b1804b1-4bdcf8ddc4fmr238473145e9.28.1798303159764; 
 Sat, 26 Dec 2026 08:39:19 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:39 +0100
Message-ID: <20261226163840.397707-19-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 18/19] configs/sipeed_licheepi_zero: remove the
 Wi-Fi packages
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The board has no Wi-Fi, and the kernel has no Wi-Fi driver.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Not run on the real board, a test is welcome.

 configs/sipeed_licheepi_zero_defconfig | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/configs/sipeed_licheepi_zero_defconfig b/configs/sipeed_licheepi_zero_defconfig
index 0c60a5c763..8e83c5c1fe 100644
--- a/configs/sipeed_licheepi_zero_defconfig
+++ b/configs/sipeed_licheepi_zero_defconfig
@@ -18,10 +18,6 @@ BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.43"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun8i-v3s-licheepi-zero allwinner/sun8i-v3s-licheepi-zero-dock"
-BR2_PACKAGE_LINUX_FIRMWARE=y
-BR2_PACKAGE_LINUX_FIRMWARE_RTL_87XX=y
-BR2_PACKAGE_WPA_SUPPLICANT=y
-BR2_PACKAGE_WPA_SUPPLICANT_AUTOSCAN=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
