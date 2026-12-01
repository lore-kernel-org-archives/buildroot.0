Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74808606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PGzytFVf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlt+WpOo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76FE260DFD;
	Tue,  1 Dec 2026 07:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j76R74phwWu0; Tue,  1 Dec 2026 07:40:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5CAD9608C6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796110830;
	b=shurJile2tlEexOeedGkJcdyHOjvs99Im4f4QFQoFsMukmTHMlTcKu8P7awMb4kFaROw
	 EsXjDWuN0Q0JynCsj0GloeIwN961jS65Nz1DKxxGQxlvVuO0Sb7tBPjv7wMtB1G+/jAQA
	 eCuk6Eqw5/Sj3x9w5RYkUVjwHV7lB0kOo5qmGZfR01/hN0CksTh/q/eJx0K1d5nQHGlf8
	 iwApdeObY2dyyGQ6mVQtmD/umP4XE0alFdkdyMdsS5WwqeetIDbsOX92W1CmejmPEfzvU
	 DrlUiCoLoHCfwy4gdVNjpy2r0CgiYqv0xW+yVqawcJ4fxkqkffJ0a5p8MZbfPPnIDhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796110830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YkS35SZpqRXsKmPQjBY4vneEZ61U8bUT5FBuNDCMzLM=;
	b=M0xYzqZ8Vsab1812WSJKiqejZH6IIkh9nXt1T7ur7URwdpJTtOHI6nkuW+rEGQkmWK0o
	 oCktDb0VjXyvgTOIYQZckdKlzKeY9SHiqIcRxCsJ/rn52qUOQntKRrX1Zs2KWPme8oiqA
	 BLcdvmArw8+TQcPhgULdg+tEV760FXTd9raaesQsHiwnbWOKGfn6EFgJzSDUd7S5P4p22
	 fyiI+gyuKjqa0P7vE3e+RoRNjCEPoDnPvw3eLjXRf1gXlcow7vOGp3cIfSy4TNMn30V8U
	 q21vTaE/7TDrY3HvQHvaqkVb9F5YnktXopWTRP2Mg541R1RxtN71HIu6HhIH7mchhNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796110830;
	bh=YkS35SZpqRXsKmPQjBY4vneEZ61U8bUT5FBuNDCMzLM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PGzytFVfGP1kbOtLTz0LbrPohYfZkOJ4m1R7O6vy1Sgla/Xrip6DGLQ4kVoIhpOQh
	 uUILHSa4s4EQd3zxEHKyLmCi5lPm2tRm3vALvmt0QxStEX14Kkbaa040uysgjGhtsU
	 T948/fRPT1rqSHibT6BrCOSunrxiqyYKS7uA/qIeYd+wk/IhWLkiNynCarLERIQ/vQ
	 bccevoCCrteL9e3Qap9NAVaBMjCr7cFPi+C1bn42Ip/WeWTTZMkeh2uoIu9zAzjstg
	 JwrG3B9Ian+i9N86vc89Nkhsey/rJX2uawh/nC9E45NzDHL+5DwALyhOGVrlfZ6bBk
	 Z/Iz+lR+PZCFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CAD9608C6;
	Tue,  1 Dec 2026 07:40:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D4240325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B7BF1407C3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bPeksiIWXMgS for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:40:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA6E14068C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12c; helo=mail-lf1-x12c.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qlt+WpOo
Received: from mail-lf1-x12c.google.com (mail-lf1-x12c.google.com
 [IPv6:2a00:1450:4864:20::12c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BA6E14068C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:24 +0000 (UTC)
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-5c07c7306e1so9326743e87.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796110822; x=1796715622; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XaRfSIrvwMLV6M87xdSOYv97y1aKpnu+Gh747hIR/uA=;
 b=qlt+WpOoB3wUe0LhNOrbhHqVhl0/jKfhde9FBi8/xDr6zeMScK8XzYC4mHis39a1nY
 riVAxzwjQLn4LObdLQCyFlPF37X5VkSHiZRI14S3QsFV6wtopw7BMTvBEyDn9R0JCHIn
 DRyjhVPiOvAM4Vcicu59rjX4pMPBVjYMUY2rx6w1SSHIsMOKQIQemLgXmk1yWzz8pbzc
 h96now3Pm3a2cp1a9Ew6jtHCoaz20GX4qTbNIynkoT5YELajpwZuf47uTvjfmIZOQjOC
 agYVxBCUwPUwijDdzfcO1c89AX8ynpT1TfB8SHbWuo674gYmkdXn3iHFLJH5U5XlPjY7
 hXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796110822; x=1796715622;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XaRfSIrvwMLV6M87xdSOYv97y1aKpnu+Gh747hIR/uA=;
 b=p0AVAyWoKiv1tlCXNE4CeT2pMXcchR7pbL94o8QI4x4ViDYwZp9oqcMIsyB07weDhK
 T9F7hUsOOFI3m47o6VKqaTM2jmnRQW95pZyOwm7qXwQtq485TEKG+eHvFKBOGzw1/SlE
 9GpOFbYYPq2kdb4bz0S3RC0j5Z640Q9RkQfzIM2Zm+ieMHf2zUBHavZliwmfPvHcuuaZ
 0ER1xM0M9YWkG7SWW6x3p0FIT7ArM1HF9Hty2iI6+nqic/KA1NIwcCtF0N0bHEJiXXiC
 LQF2uaRJBpzyU1YX79FTKNHXoYRV2fgO7Deb9lwxmmfCvqYB2aWXFaRzXwbUNWI9ZnVX
 A0qQ==
X-Gm-Message-State: APuU4Z9A2eouY8QsrPvNyRmMdcUSdi0nj9sAMlftDM6XrdZZPD/pBxlP
 ou/gvpc7XUxmKRQOrk4NPtG/Cze3/ADAGdfZ9LlOmpSOLKwyYn6mfmATl3v8JA==
X-Gm-Gg: AZFdTZfY6E4+08hoq6Wowtj2HlRckQjibjIjFoseCLqG35W777Uqw7R2vOg5P+VJNUT
 UrrKjGK4Sx2HuY8hQQrjGeN3znFklRh/WTzF2iAD7aozMlthR6+6H5mM+EB912QlCEsROCiFa3e
 nP3ffJ17teci/04Q4smSiakOxezZcS9DhPQy3OlMY3/H5TghPdJ4PEyd0YO/qWpazwhGFMAgZm9
 Okeug+rfqL0hIy05YHDUHRxFEZG44j0ujIfVX/x7Z/WTMgDNl3dgNfWNe+l1+RB7TOYl890zS9K
 5w0SOyaVEDsziQ3+Vliw/Wp//QTa4lzOZ4yP5/o4JYRwFRbb3GHHemy6R/Tt6+HHkRBSac2+OkW
 LrmQc+jFy7h1dpIpy4ax3colX1yW2CzjPfZ1h6lelJP7HVsCMt2mcJhVWgMyjd0K2MHZTEY2tIC
 eClck+PQwTEV06KJ0OsjbK0MCBzU8B9/1XLqMrvCynpy5f4ZmYj68jgtS62QFDqK9YLx4wXiU7J
 qMF9AnexkGtrcJKuKZLFhu34HUpRs5fh1y/qP2r8r1utc/3aZWeiVBUe5EqMBKdbDDI+pPJd2M2
 7TJomRzXgjeCKahj4G9cdMK1Jy4NkuKCopaIyo+mscTiUDxiaPL+Lo7GG3BdwOmwH/qQyYDuqS5
 cGO1N8ly7LXK+2Nktk4qRMPwFECC+i+1aNqs64sR53+bSN7rtOxSgsMljZ6PW29i34EZwoodoZE
 6Ddq7/wqp6t7CA01yhNlo/Bfn1fwnTqHSgXiRaY3U6e/8JNIU=
X-Received: by 2002:a05:6512:2302:b0:5c1:5703:46f4 with SMTP id
 2adb3069b0e04-5c1bc6826d9mr10319163e87.7.1796110822075; 
 Mon, 30 Nov 2026 23:40:22 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff993csm8936834e87.23.2026.11.30.23.40.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:40:21 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:39:50 +0100
Message-ID: <20261201073958.4044178-3-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
References: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/6] package/qt6/qt6quick3d: select
 qt6base-concurrent
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qt6quick3d links Qt::Concurrent in its Quick3DRuntimeRender module, but
BR2_PACKAGE_QT6BASE_CONCURRENT was not selected for the target; only
the host variant was. A configuration with qt6quick3d enabled and
qt6base built without the concurrent module fails at configure time:

  Failed to find required Qt component "Concurrent".

Select the target concurrent module as well.

The missing concurrent select exists since the package was added (36925cb53d).
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6quick3d/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/qt6/qt6quick3d/Config.in b/package/qt6/qt6quick3d/Config.in
index 3ec267734f..7ba07f0c54 100644
--- a/package/qt6/qt6quick3d/Config.in
+++ b/package/qt6/qt6quick3d/Config.in
@@ -3,6 +3,7 @@ config BR2_PACKAGE_QT6QUICK3D
 	select BR2_PACKAGE_HOST_QT6BASE_CONCURRENT # Host Quick3DRuntimeRender
 	select BR2_PACKAGE_HOST_QT6BASE_GUI
 	select BR2_PACKAGE_HOST_QT6BASE_WIDGETS
+	select BR2_PACKAGE_QT6BASE_CONCURRENT # Quick3DRuntimeRender
 	select BR2_PACKAGE_QT6DECLARATIVE
 	select BR2_PACKAGE_QT6DECLARATIVE_QUICK
 	help
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
