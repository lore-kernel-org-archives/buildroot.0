Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EB0606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 05:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TUU1uMT5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+XgT9Yt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D860D607ED;
	Fri, 11 Dec 2026 05:28:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bYcZvIZAX8At; Fri, 11 Dec 2026 05:28:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0E9C60651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796966893;
	b=PR+/1r/RpKM4bPzRKA1gaLOu8KlauClBE2+Zl80PONMxYFYDmTcT5ZU2lBJQVr9htZ3R
	 hOaOPskZkqQhZ/Y5jay+UXu774KGJGtPHJRVfHL57rM6rWKsGJGbD77qw4DxKhFnJ0EfU
	 sGfgkHlHFNWaFqX5zjT8i+ga4+nQDBESL2x5szErcvN63xRdibRaORt7woyblyMKoPjjh
	 i1VjF12jhim37a2oOpoQ76vp+g+esyIioRhABzmQ0oI7eOjs86yWgsqo5mksA/Sxctcj6
	 qQ+i2TCsCYKD/lJvzr82fY0rDcMEecVYsI39cqk3zfyWFRQqi3lUt8AeJxtoa0niNBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796966893;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eq+oXl9kjOlCJerEzSMyzHLI2Xfwam/PcA+wqDCuWqU=;
	b=a760K7d6lWJDykBTpFxQTkT155NbuIhkZjZ/xJZXjMXuBa9YAkTwgFVCogMPR/a8l4TN
	 neLga/sv2givC1jTvAIi/ZozozoVGUBTebFQ44cjZKx7kT3Bo2/BnjWgqGiEOtEoI/DDO
	 RYQ13eZBubXLD+3l+FZplpgCLh7I5iJrqbxe0Am9QbcWYDuhBg237Dr24PvCRGGSqMAVP
	 xmqKS0g9Z0DezFMyctVT4dgjqUCvVRuv1BYEoK4By2PWbS0UPivfvy+Hkv9f+rqqIdvOB
	 kSnZ3FU96eWa5Z4304ZbMmv7kqd65Hu5N5wCyNLO/UQHt4REf2ByrVvu9iWD39oM9Cg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+XgT9Yt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796966893;
	bh=eq+oXl9kjOlCJerEzSMyzHLI2Xfwam/PcA+wqDCuWqU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TUU1uMT5j6Fe9zY9+vbORzDeAbzbWXcIrBmzYeLltGulPyCb9pH4fzAPxtnpuj5bE
	 hkaM8sls88TubOQ2zWXvsm9AjnlqavyxXM5WoVsiGtVw/lTgDjKwJ2mizfZL3mUM8K
	 /43s3N8gOo7jNIOYdTZAimNZsL/w5maO6Y2NDXq2yiIU3UUBM5viejssjHHFsSLiRz
	 29ie+JuNsmfTLBzebb6zwXtX5nrFw5wuqEGLIZ12C4TWhmhChAKO4amTEfHv7GCWiA
	 ZWaGgM4RdeqiYpAewJSPe2ieUu357ttcEf/B46S28AJvxppMGWp2ji9TfeYydweR7d
	 WNu3ecaDLBfOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0E9C60651;
	Fri, 11 Dec 2026 05:28:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C590C778
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 05:28:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B822E60651
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 05:28:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hydjGI0Je0Sh for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 05:28:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF2266064E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=T+XgT9Yt
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com
 [IPv6:2607:f8b0:4864:20::1031])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BF2266064E
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 05:28:10 +0000 (UTC)
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so316154a91.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796966890; x=1797571690; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pLaZWkue0rHXJoku8j+vqLwwi3sUJKpSZeBsYTXhSws=;
 b=T+XgT9YtVkpAK/Xr9p0LeDng09RSN7llw+RyzxZ3yD/wAgkYrmbaNTMAQOL4H31Uqe
 JKPOm4j4tAX4SU7l4NKCCo1JKGUdPY2dkgSD3vda+ii2YYmjk2lSkrcZNFu/MRtBSDvn
 gDy7kguk97Us6twutdy8ZriL5JFJ96/yH1wiwuvxIAn0oTqp4kFkA2AUhMHsMOoIAcMt
 oEZMeZ0j8OHB7prrPMzBvj0Fgho682yw5RqYdubuDGmJaNpXyW7qDeT4CdyyeSdqU/FF
 uU3KUw4lDg5l/sDdZKnkjL3N8XGZ9GbHDhO9e9sac+0s1zBpyDa7vxsOajA6fjxS4Bte
 XA2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796966890; x=1797571690;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pLaZWkue0rHXJoku8j+vqLwwi3sUJKpSZeBsYTXhSws=;
 b=nwgAAKMBiCxSGDzc8i/fyU5rCNl5vkE1tX1n2yTmr0DcFsWAyxMva9sUhnXw/p2w20
 Qw16sXwdbtTBMCyal1bdcw7T0bS69CKTWaszecCGMJcL6ONWbuqlqyoBZRGev1ZID0AT
 WhSnQzKBNQbCz0pHOki8lHok/lekHjsSdDgKvWOGhOuOJ3PajhCOZYrmyeHnC1SCOMx8
 /zb2hFwcIl+1aVunYZhJmVZYPXm8ctML2S3K3ClkzU/SVr/5ZCv9GqFO10dTKXJjwTdy
 KZ4Bis6LSMjiXUt8F7n79MPRjJB0hnltoU6WPLeXgRtpX/eSCnjkqYCpSNUzF9kcH0CB
 53WA==
X-Gm-Message-State: AB4q+uGt5U47jvDyOluZeajvgegpdpcKzTaYF9sz3pn91JYfqeHVhdSo
 V+NLY9TD6011AiWx87eHnZK++zZxfTdH/DQPRItOxa7vjknMixiN7nIYWxx47GzTXrU=
X-Gm-Gg: AZFdTZfwwQJVVRkGPgg+TL39s+Qcs/qVr+oFt21rjj5ZsQhYKAFQyzV9pyz6g7i3pzN
 RMkF4RI0GP7ka5ZNxqrNdbFdfpk87pxAjuiXqolg9NGEKIoaE+1D1/DkcJEtXlg5I1IUtm4MT2T
 a4AEQSlBms2Kxw048KBXy/7TORM4rubUAQ8fQU6dnas49IfmrU2fOAZ26JkoYZbpX6qjo/OdVCP
 GpBjuKzQqMb2cFo7MD5yVmk642/8FNMieZdjfa3qJByde+rpl/FYwj8sYB/Zi7XFe8CDwjxel36
 OQ8XrSex+R6v8UpABR2xAjMSdv+utXyndSKw8Fcetr3mPGoUnRTj6mxByVZMXviq1f9cv3KMApK
 l1y/iOIPem1J/Lefx0svYMkrXKwqZ/xYY3vtx3Nr1pDOVup7L8v+cuoaZl/l7MUiBbKepkHBWFL
 l9EcjyP3ItKwDxxc3IkVJexK4prT0lOkzT+yrcRi0QLM8fR7B/OhxQPgwgd3Ee/8K1wN/oybPPE
 5ipfKnH/CHf5+aw075IyByrkHYlabLAygXQtWiJ8bHaq0YeiH7IYlueRRsa7NYasuyyUOxihkLd
 Fk8wUNr66t5vh7quqS85k8z+RB6SRDjFPl+G3fIGt0oaAEVAlkzHhY9uMSValj4pNUjAvfSqd5x
 9BrV0ev1hfM3rY2iT
X-Received: by 2002:a17:90b:3909:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b8ba875246mr1202506a91.38.1796966889493; 
 Thu, 10 Dec 2026 21:28:09 -0800 (PST)
Received: from arch.localdomain
 (ec2-16-106-38-43.ap-east-1.compute.amazonaws.com. [16.106.38.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc3ba213sm1148174a91.2.2026.12.10.21.28.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 21:28:08 -0800 (PST)
From: yjun <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Fri, 11 Dec 2026 13:28:03 +0800
Message-ID: <20261211052803.62722-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yan <jerrysteve1101@gmail.com>

Fastfetch is a neofetch-like tool for displaying system information,
written in C, making it much faster than neofetch, and actively
maintained, unlike the now-archived neofetch.

All feature libraries (Vulkan, Wayland, X11, DBus, sqlite3, ...) are
optional and dlopen()-ed at runtime, so no additional build or runtime
dependencies are needed.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 DEVELOPERS                       |  3 +++
 package/Config.in                |  1 +
 package/fastfetch/Config.in      | 16 ++++++++++++++++
 package/fastfetch/fastfetch.hash |  3 +++
 package/fastfetch/fastfetch.mk   | 15 +++++++++++++++
 5 files changed, 38 insertions(+)
 create mode 100644 package/fastfetch/Config.in
 create mode 100644 package/fastfetch/fastfetch.hash
 create mode 100644 package/fastfetch/fastfetch.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 569d5e475b..f0d60a2b42 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2132,6 +2132,9 @@ N:	Julien Viard de Galbert <julien@vdg.name>
 F:	package/dieharder/
 F:	package/easy-rsa/
 
+N:	Jun Yan <jerrysteve1101@gmail.com>
+F:	package/fastfetch/
+
 N:	Justin Maggard <jmaggard@netgear.com>
 F:	package/dtach/
 
diff --git a/package/Config.in b/package/Config.in
index ba36f00707..8e18938841 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2780,6 +2780,7 @@ comment "Utilities"
 	source "package/dtach/Config.in"
 	source "package/easy-rsa/Config.in"
 	source "package/eza/Config.in"
+	source "package/fastfetch/Config.in"
 	source "package/file/Config.in"
 	source "package/gnupg/Config.in"
 	source "package/gnupg2/Config.in"
diff --git a/package/fastfetch/Config.in b/package/fastfetch/Config.in
new file mode 100644
index 0000000000..861c530435
--- /dev/null
+++ b/package/fastfetch/Config.in
@@ -0,0 +1,16 @@
+config BR2_PACKAGE_FASTFETCH
+	bool "fastfetch"
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_13
+	help
+	  Fastfetch is a neofetch-like tool for displaying system
+	  information (OS, kernel, CPU, memory, etc...). It is
+	  written in C, making it much faster than neofetch.
+
+	  https://github.com/fastfetch-cli/fastfetch
+
+comment "fastfetch needs a toolchain w/ threads, gcc >= 13"
+	depends on BR2_USE_MMU
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_13
diff --git a/package/fastfetch/fastfetch.hash b/package/fastfetch/fastfetch.hash
new file mode 100644
index 0000000000..900c8d271d
--- /dev/null
+++ b/package/fastfetch/fastfetch.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  7d5964e7e91a2bc04725cf8fb7f4b0481d528e797dbf2ef60a095cc1b82123e7  fastfetch-2.72.0.tar.gz
+sha256  f30fab2451411172d78522346e91eae63ef1ea11c3487bc9acd0a68acd8c9571  LICENSE
diff --git a/package/fastfetch/fastfetch.mk b/package/fastfetch/fastfetch.mk
new file mode 100644
index 0000000000..ad6f9e1e50
--- /dev/null
+++ b/package/fastfetch/fastfetch.mk
@@ -0,0 +1,15 @@
+################################################################################
+#
+# fastfetch
+#
+################################################################################
+
+FASTFETCH_VERSION = 2.72.0
+FASTFETCH_SITE = $(call github,fastfetch-cli,fastfetch,$(FASTFETCH_VERSION))
+FASTFETCH_LICENSE = MIT
+FASTFETCH_LICENSE_FILES = LICENSE
+FASTFETCH_DEPENDENCIES = host-pkgconf
+
+FASTFETCH_CONF_OPTS = -DINSTALL_LICENSE=OFF
+
+$(eval $(cmake-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
