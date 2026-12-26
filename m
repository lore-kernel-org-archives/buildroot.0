Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F62C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DPSmjmaQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CA0vof/f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1BED460706;
	Sat, 26 Dec 2026 18:24:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KIrd67C68gCd; Sat, 26 Dec 2026 18:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2AEB260653
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309462;
	b=n6LRumajMUR2BFkFstpEBFRBuTtHo5nJfskzKIhz4why5WSLDzVDjumNIqPrsqJZdhMt
	 Y9uh3lh3Enn0d5G+Or9P7Cq8IyuKsYXR79cCsohLqATaMjpLgb97yiV6tUgSVeUDzT0zn
	 ZanFDCkQpMPo8cim4UGFcCee7FhxCGSMxKkAMJVrKk4yRgXuR3DIVhclnr5jJWMpvBOjh
	 BZt4zd1POThRtywaH24z58D1wqeZ+oir35LziNd5C7zUtW/YQ9nPlWhGUCLui/zH8kPfB
	 ECMoTMQzeWUvLhkzvi9Mdnf+96ife/iBhxH4eX3+MRf9/VzXdmERSapWXKFlPWqR9gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NT0FujVE9SlDnLmAcm5KLLn4tKC3FGCAeEebBSfk4k4=;
	b=HjFqEGL0gOA71tGNMGCMfHWse7LaJbUg1MQHAtGraJbxPgE5UmvBdHM9GVH6tmDMFJQF
	 Pp42Z7Osmwr9FV76ap79cIypQbJUhK6NtCtQ6Anq1ILRvHYtlb2YAkcWrSr2N7sOIOmV2
	 41Ux69VnQb6LviTq7z9Gkk3XMCq1LfT9d9J0hwfOjZrvjejOVi2pftbJZfQw6593HK774
	 Celkx6QI7zyTxPeYcUHtUONKDI4q0hqJKftnsWYK5nqbSvsshcJks8RAeRMB6wlQuRJTL
	 6RBatvnzgVyLRibQ72/7hS0Y/IPjuVlrMzeeUH17WKjHjntimFJOwHhPYPLTyGKgpsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309462;
	bh=NT0FujVE9SlDnLmAcm5KLLn4tKC3FGCAeEebBSfk4k4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=DPSmjmaQ/ei74bXvXtU1Vmbs2c88AoD60re87gGcu+pb8eq/AtVRWFx4irDjy8zsM
	 1JSQaYqA76D+CIouZ2qiuk899qX0Y0KD3yVa/Zif3tddWC/8bVDXRP0YwkDs7hopCF
	 VfSuJmE1XCqhBwUJrqBt3LEBhilDMP8u3PC4Ni+omEIh3dcXYhURx1N10Ac+MQegLq
	 5oNqf9WbA1XZqAX4lGmoVKH8zk4ldbZliXb5Px7NfGWtFT4XRSWvrsjNGlBp+xKetd
	 600MQ0HegDkKu9fuJUXizXX4gMbzFpe9etrTkeCoGqf9ak7+AbT4V/t91AMopjQCbP
	 g3N2OBA8jdZDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2AEB260653;
	Sat, 26 Dec 2026 18:24:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 612A32F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E68140082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RqIln8ViTGmX for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 570DA4004D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CA0vof/f
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 570DA4004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:17 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso3124858f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309455; x=1798914255; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lbKGVHr8rM/z8LsOGkSeOOynXdgO6YqnC1uA7k1lZOA=;
 b=CA0vof/fcWQzsrecq2JcqfynfAvFt9v7iz4Fq1SRLitk8zLReDQitTQc6d9DHjTIAO
 M2iT6hVm1JuON5fb1aeoY+4YqgUHNDhw5MXlBDKEK1VaXrLFj4GJVJcmLhjqAHYQgeZW
 ep6F94q/X894NxtUOmgi1cSh+/8psFwzqkE9ogperbChjRnhAfiaaeAaNn8xLkYjp3fB
 Bo4NseY8MaCrroqD8qBvtOzXE5K8q71YfLJT/g6pNkhk7rYFKvDHGutR6T6GmNjOGeDf
 9D9HkrlBF6xJN2IqNwsuFMJntS5zK4AqZRqWHY80WjmbMQS9Z8Whtil8LrB5Czx5F5Xc
 uJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309455; x=1798914255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lbKGVHr8rM/z8LsOGkSeOOynXdgO6YqnC1uA7k1lZOA=;
 b=Pf/XtCcD5YXC69KodNqi4gaeAcQcsqXSjYWx1kucpj91qIZVQh1ZqZjNWx8k11tscd
 SOurztyLg9Boqm2knPWomdMXMQV3jPz43mQgq/8YjM6uydomfrXTLwmEpLA/uGEeN/SV
 XYX+mENMV9gSBYxO2RjU4oPq7VgnHB1SX0ddOxstRFoPFLLAuSG2OTAnZlaQlZYVsazl
 s6t4v8bqMUlntcy6X9it8W9BXm8gMplRCqPYZXliLXTOIb/1PdsVRuE3HylwiY3z9s8Q
 d/w+EYhHN5kngtqvt+oOQMkK+ii+G1/mibHmrGv0wAw3Dt9gITME5UjoYNn9LiZKjleb
 7usg==
X-Gm-Message-State: AB4q+uF6uE9M5QkSbRO53vUfGKpEpohpeYCdjjWS+RAYlKqHAJKen++V
 Uu21MuWXssUIQRGLckz9ILrXS4JZDdtC6xUiURkPc7CLyHG1mIzZo1vwNLu4EHPF
X-Gm-Gg: AZFdTZeRxUkZntco3Hi8YNv5Be/DOt8UEo5UxYij8DYj8X8Xex2T5h3MXESFUh/WU7Y
 5T6kaM1OW9uDTxbFNfR2rZFl4YDhLXhkIYSQQA8H90beXXWZjDFcJURhzv8tXC5pb6DxXiw25zY
 DwWLjTKCRTZmuiu4ciDdlsQgwVI5j3d8iuiNdb9AeN4VWmMWnYwR100GimTlfOUE7Qha9QwP3s3
 MPRxbCdTtFgye4e7rH6mqRYZna01n4j4EEKCDLgeTPr+vPiLZJ6hLwq5AlPGBqip6c5SAT/DqGY
 CE16h+qIzjHT5GO8i3qxs7aSuCpgimMLNeLqTeKiWbYwnEASc9T4zI3Fu3BYfuiWBfbA9vO9dXn
 BQjWEGc4ts5HUTdw3jpUyju9zClnFBCI2XS07SEkn80BBCyDC0z5qb0yMNVaSqyS1JL8Fj8pPCy
 F5QsSrdyVBnajv0ikPVF3mNVMe9jZfImy/RH+GNj7BPheTFna3KcEBltHQTJH1KqcWWdDLvgxWv
 Difn4/5jnQeJ5ThDUKsJEnXwnTp/wpF1lAg34Ko5FGLzP0RLeE9qQfcGHtwIPJr5fYopzBCC3DM
 XmwsStefz59smtfyNofJ4brrhoW7HiA51uI1K7Xc43CynJ7lfxdMh6VRcYWxipjiB7x8y7LV
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id
 5b1f17b1804b1-4bf320e1018mr25015365e9.11.1798309455311; 
 Sat, 26 Dec 2026 10:24:15 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:14 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:29 +0100
Message-ID: <20261226182332.679010-16-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 16/19] configs/sipeed_licheepi_4a: bump Linux
 to 7.3.11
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

Linux 7.3 is an LTS version, and its device tree has the Wi-Fi of the
board.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - configs/sipeed_licheepi_4a: fix OpenSBI with gcc 15

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-17-angelo.compagnucci@gmail.com/

 board/sipeed/licheepi_4a/patches/linux/linux.hash | 4 ++--
 configs/sipeed_licheepi_4a_defconfig              | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/board/sipeed/licheepi_4a/patches/linux/linux.hash b/board/sipeed/licheepi_4a/patches/linux/linux.hash
index 7835000bc9..5fd3ade857 100644
--- a/board/sipeed/licheepi_4a/patches/linux/linux.hash
+++ b/board/sipeed/licheepi_4a/patches/linux/linux.hash
@@ -1,2 +1,2 @@
-# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  beb902a5f69d9e57710112203db38111dad6d30556ea8ce389284c8077fe944d  linux-6.12.18.tar.xz
+# From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  8113b22d40f3b971283e134e5c666b3ad7f3874d9c1e9bbc0356ca3ff6cfc65e  linux-7.3.11.tar.xz
diff --git a/configs/sipeed_licheepi_4a_defconfig b/configs/sipeed_licheepi_4a_defconfig
index 602cd50e0b..a85bfbfb5a 100644
--- a/configs/sipeed_licheepi_4a_defconfig
+++ b/configs/sipeed_licheepi_4a_defconfig
@@ -1,7 +1,7 @@
 BR2_riscv=y
 BR2_RISCV_ISA_RVC=y
 BR2_RISCV_ISA_RVV=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_3=y
 BR2_GCC_VERSION_15_X=y
 BR2_GLOBAL_PATCH_DIR="board/sipeed/licheepi_4a/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
@@ -12,7 +12,7 @@ BR2_TARGET_GENERIC_GETTY_BAUDRATE_115200=y
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/sipeed/licheepi_4a/post-image.sh"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.18"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3.11"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="thead/th1520-lichee-pi-4a"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
