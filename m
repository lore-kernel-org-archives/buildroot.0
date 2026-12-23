Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC5C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pr1ZWGtX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UhQKOHjA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D786B60AB8;
	Wed, 23 Dec 2026 10:18:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i0XsCYL1JOVb; Wed, 23 Dec 2026 10:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD0D260AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021080;
	b=CqtUw6bOWRx7rUtgnYzAON3/TdWzVprM4c+Gm/jbA0vq/D75CiiYc5AYJGdMFnNpE94I
	 UbcUCb1e6bWD6uZtAuot3UPwq47wwiJOaDbyGdwqthipEcELmWhhJ2YPhe/1q1/pI8yCb
	 ISkA2YqtzedHK67+gi8Ty/aWPnzxn3XOB4XxRPwhMmK35e+UIl1bTzYOHtisKLnQbGWoe
	 vcnka7K9XZDnF5BMUaoBwnRkl+WRLSRy27zVwm3NkLolouLzSloJ28eh8a2AqknCXyHFc
	 ITNI27SoyDIoq6TepIb780WZR3JDLozcjbMXI4To90D5rFSh00VA4saZbW8U8ObIkWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nnU+mFqFZxGYJc+X6oEi+pCkf9M4TN4XL0F+ZH8EqGI=;
	b=baW8SUCR8nYzvN7SYMuiP1btvMmcwGB/S8LpRlRP1fCj1EQZBNSVcC6mFV23fkzV8iGC
	 Ecjnm1qIfV2NBi7e/HJe/o+KyRe3zDbx1xMPVKVJmZ6c/9oOPQvVKMaaiyWIY8V599tO7
	 8TJlQoGWGYWPWEHp0dCLyhbl90Wvq2GHEPl5hxfOMbLRdRrC+P4/BkYKg2enGSBPL1qcQ
	 4k66nrBV7HmI7FRO83cMmitngkzqqntZ9jlO7NWwlYLs9WK5spxVR2ZcqItaEj/UoBqz/
	 OdM0jCGh2kPqU19wzn7vuUK+q9KsMD4TsOGilT56HwU6W9AxVwrp4D32xJhByJ5oJng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798021079;
	bh=nnU+mFqFZxGYJc+X6oEi+pCkf9M4TN4XL0F+ZH8EqGI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pr1ZWGtXTZXaiC/H6QnBlXiJ86taqaN3Rgs0NFGOWmQsUfelyf40VpnoC7dFuZ29n
	 y++Ztyl6i/3KzmviVeHRXjqFrYfQnKJ8DOIF1b51NTGglWL5zVUoraOMMyCESdnQMN
	 6yMfXbwWg6ozrhOiNPnKKHK97MyzXK/+EKgo7Fz77Ql98/8+Woiqadu01Y8Lr2zwwn
	 ufFsOlAWvVmUNRg8tBY+VStBxxYxLO1eXvQhvaNtgPY5fgVmyprt0miIZOslRpf/Ht
	 NoZmJTA82TK2nqaQno4B1ZNqx6vTupaaK+fLMq5LrgeW2VZGemDWoyOAoPhBw8ZePT
	 7ySBm3J6tIitA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD0D260AAA;
	Wed, 23 Dec 2026 10:17:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 058396C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:17:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F0459401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-GA0ZYr_eyO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:17:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B1F5F40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=UhQKOHjA
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B1F5F40120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:17:56 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1036680f8f.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798021074; x=1798625874;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8HbWq2u8kLZ1rcnCjVAzzdiZN4UAf3FlT/JuSOnHcVk=;
 b=UhQKOHjAGGb0CpzdSha1+gK2eqaumaYr+UUFINfMzLNap1E/luzl5wjwF7rQPRaTuH
 16E794nEVv5IQSwwCd/l+h15dPu8xrjausav3ecaxhi4lnM9lqrT7/lJqGbETt5ZKDib
 a7g5QiZwLt42dJreJMmjKe7IESz40lFmBmcU8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021074; x=1798625874;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8HbWq2u8kLZ1rcnCjVAzzdiZN4UAf3FlT/JuSOnHcVk=;
 b=X2F/lJEBE3rcKuwSxMRPC2yFhfrQCkXZRsD0kaGFpt5BcVAGRSx2CN87K39iPMh4nG
 XjiCditYZN0SyEzg+a5+RoWo2uBtIAj5I5/k7DCt4BqBF6PCBEEFoIxVvjuIiZrP+W/+
 EALdfwJ2Jgtpsmh3dL/ZpaaccFFhFhmoXVSwn33CtTLAdjkO9ONdarxV+RBkGSoxlDOk
 6C32JzXx+kCA12KazV8pMPZvgAYVsHAd2HnrjnSw8A/UXdUvKWebJisRzFKJtwUE/hAa
 Z4F3R56/dm59wNtojWLAaYxvnvzZDZo4KotdF9g0XQrJ/iuRlZm7hMJSaHkbNZybkP+V
 Qp4A==
X-Gm-Message-State: AB4q+uExHiebyON0IS2PEL8FRD0+3z8HQ11X7dFw1jjCKQkM2tq2Rq7+
 yJ+CZ6x2gwMfCrXVB3RGcuq7FbD79hKc89Sba0C+i4nTKBIkWC4EM2+ky2K87fx4T7njRpiorms
 mE9rwli8=
X-Gm-Gg: AZFdTZeYOCZjcjwAmE+iVLRJXQisDG2eZSiSx7rJKMBZwpHY35A7w0iA32Y0FTi/9Si
 KbWPZeRVm8dg0rj5gdbJGKkJNz3q5Vbi381xGUtIwYpooiopxrc5G6mathKA/cBF9JEfMf83ljB
 YAzqV+gwGmdRXoSnFmNkKplk/5dfzFGMKHb2QyBJpWaJCGmSy/D7WRLrGCcHCSMMjbblqXJQF6n
 GKqu9lIvQjpahAfisQcLV5qFYupLsafw8VDvChOobdFBXXTr3vRaY3vfs8qdJVS237HYnjwOx2e
 CZAKOhCCrKd+DnM0Z/Nba5V6o8f5vQ8dgkua7XHzIUIyrkMn3P3MqqpmqoDfJDbsRMlnxiIYekp
 eUC5iEZrpZJp9aW8eWI1oBJIZat32VJ6vjqtQw+8OsW63iyc3P5qB5m7APmyr+FtXCUnnyPkpqz
 zcomPebotk2a18UnEnGpLQqzYdbyQ6g9IwfzCV/4UxKhYvJF08yI2MLQSQqNypbHayq787c8sun
 jbprkJ9XwB4j27xVrRjqQGz99zOWCSZ8/dd7dm6JRScAy3cTJm9A39sJJ3kACiZDuT2JGVnRnxE
 WudaCz6AnYX0TZHAEwlLW6QJ/E0dL8/O3BZAlCGiBaEvwuvK6YMBrX0XxN+2INSj1OJajHmOXda
 KqmkmdiOf5QuApGP1Bdl99AUluR+ne5mp9NicmttP2MBknc/VxdkeqfIMZr7+C++NAHFoFfWwRL
 8VVGbRf1u0E/KWDFBMqF2UsE4wbzEh7Ctgt/YnlYbq+3gGFNx/RQ==
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id
 ffacd0b85a97d-4effbcca405mr9180358f8f.43.1798021074278; 
 Wed, 23 Dec 2026 02:17:54 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efbba2373fsm22563371f8f.27.2026.12.23.02.17.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:17:53 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 11:17:46 +0100
Message-ID: <20261223101746.87987-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/libfwumdata: new package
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This library provides an interface to parse, validate (CRC32), and
manipulate FWU metadata. It provides a minimal API to allow any
userspace applications, such as SWUpdate or RAUC, to modify the boot
bank selection.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - Rebase on master
  - Add Reviewed-by and Tested-by tags of Giulio Benetti

 DEVELOPERS                           |  1 +
 package/Config.in                    |  1 +
 package/libfwumdata/Config.in        |  9 +++++++++
 package/libfwumdata/libfwumdata.hash |  5 +++++
 package/libfwumdata/libfwumdata.mk   | 16 ++++++++++++++++
 5 files changed, 32 insertions(+)
 create mode 100644 package/libfwumdata/Config.in
 create mode 100644 package/libfwumdata/libfwumdata.hash
 create mode 100644 package/libfwumdata/libfwumdata.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 4dad46012e39..17c5d187782d 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -848,6 +848,7 @@ F:	package/iana-assignments/
 F:	package/inih/
 F:	package/isocline/
 F:	package/less/
+F:	package/libfwumdata/
 F:	package/libgphoto2/
 F:	package/pocketpy/
 F:	package/sscep/
diff --git a/package/Config.in b/package/Config.in
index 143b0f318f20..6f8c1e3dafec 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -535,6 +535,7 @@ endmenu
 	source "package/kbd/Config.in"
 	source "package/lcdproc/Config.in"
 	source "package/ledmon/Config.in"
+	source "package/libfwumdata/Config.in"
 	source "package/libiec61850/Config.in"
 	source "package/libmanette/Config.in"
 	source "package/libubootenv/Config.in"
diff --git a/package/libfwumdata/Config.in b/package/libfwumdata/Config.in
new file mode 100644
index 000000000000..a61cfe8f4d70
--- /dev/null
+++ b/package/libfwumdata/Config.in
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_LIBFWUMDATA
+	bool "libfwumdata"
+	select BR2_PACKAGE_ZLIB
+	help
+	  Library to access Firmware Update (FWU) metadata.
+	  Provides a minimal API to allow any userspace applications,
+	  such as SWUpdate or RAUC, to modify the boot bank selection.
+
+	  https://github.com/passgat/libfwumdata
diff --git a/package/libfwumdata/libfwumdata.hash b/package/libfwumdata/libfwumdata.hash
new file mode 100644
index 000000000000..b53b9d288c47
--- /dev/null
+++ b/package/libfwumdata/libfwumdata.hash
@@ -0,0 +1,5 @@
+# Locally calculated:
+sha256  39f7fa826650cd7f68b0fd63da99d9baffffa27d3b366c496b39526e1f62b511  libfwumdata-0.1.0.tar.gz
+# License files, locally calculated:
+sha256  0558101984550fa84d1d13c2af11d116c20079d2be58711e8d99cadce7009192  LICENSES/CC0-1.0.txt
+sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  LICENSES/LGPL-2.1-or-later.txt
diff --git a/package/libfwumdata/libfwumdata.mk b/package/libfwumdata/libfwumdata.mk
new file mode 100644
index 000000000000..37882b824b0f
--- /dev/null
+++ b/package/libfwumdata/libfwumdata.mk
@@ -0,0 +1,16 @@
+################################################################################
+#
+# libfwumdata
+#
+################################################################################
+
+LIBFWUMDATA_VERSION = 0.1.0
+LIBFWUMDATA_SITE = $(call github,passgat,libfwumdata,v$(LIBFWUMDATA_VERSION))
+LIBFWUMDATA_LICENSE = LGPL-2.1+, CC0-1.0
+LIBFWUMDATA_LICENSE_FILES = LICENSES/CC0-1.0.txt \
+	LICENSES/LGPL-2.1-or-later.txt
+
+LIBFWUMDATA_INSTALL_STAGING = YES
+LIBFWUMDATA_DEPENDENCIES = zlib
+
+$(eval $(cmake-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
