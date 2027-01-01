Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C6606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aPEBHXAK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=k+6tSFT8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1594608C3;
	Fri,  1 Jan 2027 23:00:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VhHOb6fYJs8D; Fri,  1 Jan 2027 23:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 623736063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844445;
	b=PJpAQDCbyB6XSt/wAGe/PhN7ZM8TqTffhDCZS3c3c+2aDcWq8EUzoduQdTmi39dLMz2q
	 NhxFQR547K1dsXbjJuyOUF5Jnwd6RNNlbCTwoSgsx+emA068DKvYnFbof9MfxajKhyaHq
	 cfPu+Ffcr4T4M21evodSZGfFOEMVXK0goz8iRmNmtnS1oAwmDGkEBOJvdEv16S35x4Blw
	 QFoElHOtRTacGrvcI5S98BGTGIcDmiAVp4n7Q6v/3rPGzvXhfYRzNsGS//lRCQctvun6i
	 Y1Egd4bV52mClxUqihQgIjDAP1mNaoP+cvOo6ISz0FmTTZxP2bYBnEbJ0byA7fY7GyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6TMvxrn56LeZbLpCyShB3HVV/iH2ybtf81S01xy03l4=;
	b=Kv6PQyB46Iw5tN4daVkVudNH0EHItIfq8mV+wLT+UZDBPkQteVlliAZvtneBcY/R/Cl+
	 oFxxjoqALdmOKWH54kHJLCAj33MxjadDCEPnlp60SJtF4LjOogkwMwmWv4jQYiCnJYQ1s
	 LtuPIMY530gQRyftAZjq0a/uJjFl7w3FtaMVKbRp2ol2Bot3HQ1NkJpxFS8I2OuFDlzSQ
	 ibHmQf1EPQ8Ai1fUZpm6rURlJPCKYEETi3QfJzZYETi1ntj5CQeGDv912IZSo/D4thXcq
	 XQclVzciAgQmoo0zBjgreXfDgkSnmMhtdvOz1DDElbH8ywjBmcCknS+k4zGtdfpWgng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844445;
	bh=6TMvxrn56LeZbLpCyShB3HVV/iH2ybtf81S01xy03l4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=aPEBHXAK59B9IEmS0y56ef9xyXSIp/EJBeLQkjp2sZeVoVcz3gb7G4qBs3Td1Y/9C
	 tjVXaGZLmiN35Z+xl1c1J3DY4E+WEIjSFw6110yp87RcQbLdzEJi4RVcZ7OKFNY+Gr
	 HeVHYeuzaVzhz1Otny2FIwU8upVvXibszRrj7Mg926uY8heTogcz+KvI9fPBiLCXiG
	 wPYi84Q3r4U6fQ2B+xkqV4xGcQUkbEpUrgWdD7mT7jp/VWalmw6RvUSM6/VS7D4kTx
	 YhLAOv6IDLLWR44HgWwooZZtdwYBCjsVEA3h4Y7KOnTu7cLayfqA0VRdFV4g9Cqx0F
	 HFxVBehiW85AQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 623736063F;
	Fri,  1 Jan 2027 23:00:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 48A21D5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2C38A40A38
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6dD6JAm4ZUf8 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:00:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E6931406BF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=k+6tSFT8
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E6931406BF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:40 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c59fa9b695aso1327624166b.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 15:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798844439; x=1799449239; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8q6ayE8ZiGeC1xgt797IF0lpHZ+T/x2exD5aXidIv0o=;
 b=k+6tSFT8mLc37hZlZdL28VwHa+AMxtbNF8hlGRCjmiFCbfZqlpe4WT0/NcaRaQgs+T
 xW2Ii2qgAQdfM5AT9Sb0U3y3KAkseCYN57fCh2lnUTy9AAB/kq4TmJomgZtXWa4QVlwO
 8L8OaiGO8miJMUROI2PBoqQdMcwsJyZSr4uvPVDT9VzJFElXWEJdOpUR+kaRqNGYfAVE
 b5TNsxrZkc4ZfgvoFak6OWGjvdubz+wX1OGS0+8hIF8mRXj3KHqgI2n7qjq/E1uTMRSB
 gQXkVb5dVknmrLWZnZ/ifUEWMifSyxj3soUrfHRv2mctdx5TUnW/SeRskmjucXDgNd6C
 2kZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798844439; x=1799449239;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8q6ayE8ZiGeC1xgt797IF0lpHZ+T/x2exD5aXidIv0o=;
 b=wsdOPObf/2IjnkBT07ojhY/jkheKTM08AMxN+0L3mkk9E1OS6AUiHHPJsiA0rqQ4aI
 I0qicoqkgz67d3KkaLqr/+2+H78EGkgtPvhmHoZdkyPyZ4kSuZ+4yGDA1l5e3B4xin8J
 NGHYnFNfDqF9H1tZODVzVQ8JkXws+XLuMiUAt/F0J0irvYZ0Zp9a4f7q1ZAhkc/ph3uQ
 /zJVRrDQbMXXktgJAATjD10q8xLRzQtXSHmYqVtPYnsipS4mhrsA+Asq7AhcdKDPxFcH
 +p9oBcz85AibQrYuqHI7MiPjeGngHdaI1icJjbvrxGcYIBIc6l14l5/UQtAFXmHP+wPV
 0I8g==
X-Gm-Message-State: AB4q+uG1LBlH3hoLqkEmeuzRXW24ClwhBbeQfsUm3QD7k5SI7SMsubo4
 /POQ4voWGjgkhdP1g5ySA/Ay071VnWoaDNB/hNFIgJw+hM7Q6pwn8yYFxNldXg==
X-Gm-Gg: AZFdTZdBYN8f5K8gN3INBEM9Z2ujJfhQXG0OtQPJGZWboGfB1nuy51aY6iaQpKoj2KK
 RE/TU8lOPOtcbYkzcsuKE7jfWQrV78/YNfcayw7OoZIsFku7Nk/wf6dN3MDvPJZzMbnxEmmAQS9
 WDOpwF8EmHSdtQf6XyROAYjyIQ8WJnYy9M39uRIvC3BBJJz/wzKkI9XVBH0Qoubv+V3xLWAdUHe
 qmjC1drGAuXEYarpBxJ7h1jg+nR+oBPV4hY3cZDWemd4CC+Kc/XJ1OhjOzSOZsZc/n2JL+DnoQH
 YvvTN00jWd++ANxl69+eLM14gqAvxV6LwaA4ZGfyH7UABoe5Ds0Ry9x6qoezfoWkFhWtORCj7fJ
 6wKtHBTOGdtv6zo9Vw10E2u8joafyf2Pr41qB0vvx+Vg1jAFJ5SFRrGfxuBfVDTcK96609I3t87
 gUxhh5t0Bodedku5/aQFpJDeKZz7lUAE5NU5ZhoqradMGWsU1yfITWmiTd3OJInyIRSz+WYVK5d
 FfjuocH0H2xgnQFDjTE9M5CQQjjyN7yoGdxGYevhSwGF5bb0QohNnP8B6vgO/G+K3fE2t0Afijk
 7mv5d76bIaIQO7TTSb97aILw345f4hTMDFikNlIYkKEmHfa5NyRKUJ+G4MJW6mMj9gO9vo2C/Tl
 MIzg2bQJem1sZ9kABGh9q6Nzoack7Zg==
X-Received: by 2002:a17:906:c10b:b0:c34:e9fe:82ed with SMTP id
 a640c23a62f3a-c59ea80ccafmr1974771566b.28.1798844438436; 
 Fri, 01 Jan 2027 15:00:38 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2916sm1220510366b.34.2027.01.01.15.00.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 15:00:37 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 00:00:37 +0100
Message-Id: <20270101230037.3008400-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH]  package/{amazon-ecr-credential-helper, crucible,
 docker-credential-acr-env, docker-credential-gcr}: drop NPTL dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: "Yann E . MORIN" <yann.morin@orange.com>,
 Fabio Estevam <festevam@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These NPTL dependencies were added to work around the pthread_getattr_np()
failure in Go's runtime/cgo on uClibc linuxthreads. None of these
packages needs cgo, and since BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
depends on NPTL, they are built with CGO_ENABLED=0 on linuxthreads.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/amazon-ecr-credential-helper/Config.in | 5 -----
 package/crucible/Config.in                     | 5 -----
 package/docker-credential-acr-env/Config.in    | 5 -----
 package/docker-credential-gcr/Config.in        | 5 -----
 4 files changed, 20 deletions(-)

diff --git a/package/amazon-ecr-credential-helper/Config.in b/package/amazon-ecr-credential-helper/Config.in
index 2efda5cd49..93bfb51e4a 100644
--- a/package/amazon-ecr-credential-helper/Config.in
+++ b/package/amazon-ecr-credential-helper/Config.in
@@ -1,14 +1,9 @@
 config BR2_PACKAGE_AMAZON_ECR_CREDENTIAL_HELPER
 	bool "amazon-ecr-credential-helper"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL  # pthread_*_np()
 	help
 	  The Amazon ECR Docker Credential Helper is a credential
 	  helper for the Docker daemon that makes it easier to use
 	  Amazon Elastic Container Registry.
 
 	  https://github.com/awslabs/amazon-ecr-credential-helper
-
-comment "amazon-ecr-credential-helper needs a toolchain w/ NPTL"
-	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL
diff --git a/package/crucible/Config.in b/package/crucible/Config.in
index f52f871d0b..1e1b29c3df 100644
--- a/package/crucible/Config.in
+++ b/package/crucible/Config.in
@@ -1,14 +1,9 @@
 config BR2_PACKAGE_CRUCIBLE
 	bool "crucible"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # pthread_getattr_np()
 	select BR2_PACKAGE_HOST_GO
 	help
 	  Crucible is a One-Time-Programmable (OTP) fusing tool for the
 	  i.MX family.
 
 	  https://github.com/usbarmory/crucible
-
-comment "crucible needs a toolchain w/ NPTL"
-	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL
diff --git a/package/docker-credential-acr-env/Config.in b/package/docker-credential-acr-env/Config.in
index a4f7766fdd..ddb101d52f 100644
--- a/package/docker-credential-acr-env/Config.in
+++ b/package/docker-credential-acr-env/Config.in
@@ -1,7 +1,6 @@
 config BR2_PACKAGE_DOCKER_CREDENTIAL_ACR_ENV
 	bool "docker-credential-acr-env"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL  # pthread_*_np()
 	help
 	  The ACR docker credential helper is an alternative to the
 	  existing file store based ACR helper [...] which relies
@@ -11,7 +10,3 @@ config BR2_PACKAGE_DOCKER_CREDENTIAL_ACR_ENV
 	  to push to Azure Container Registry.
 
 	  https://github.com/chrismellard/docker-credential-acr-env/
-
-comment "docker-credential-acr-env needs a toolcahin w/ NPTL"
-	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL
diff --git a/package/docker-credential-gcr/Config.in b/package/docker-credential-gcr/Config.in
index 6845d5e198..1b24ff0e59 100644
--- a/package/docker-credential-gcr/Config.in
+++ b/package/docker-credential-gcr/Config.in
@@ -1,7 +1,6 @@
 config BR2_PACKAGE_DOCKER_CREDENTIAL_GCR
 	bool "docker-credential-gcr"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL  # pthread_*_np()
 	help
 	  docker-credential-gcr is Google Container Registry's
 	  standalone, gcloud SDK-independent Docker credential
@@ -10,7 +9,3 @@ config BR2_PACKAGE_DOCKER_CREDENTIAL_GCR
 	  eu.gcr.io, etc.).
 
 	  https://github.com/GoogleCloudPlatform/docker-credential-gcr/
-
-comment "docker-credential-gcr needs a toolchain w/ NPTL"
-	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
-	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
