Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F875606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nTRjPBAV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=X6rShIiW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1062C40B4D;
	Wed, 23 Dec 2026 14:52:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0eOzHSJiAS8; Wed, 23 Dec 2026 14:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0149A40B4E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798037536;
	b=iMBdOo+z93UjYnK/wflP/9oYZDkYQIU1XkV3wKdrKZFHq+ug8747pgdMx10tWQ5HgvKM
	 MB5CTatRfBnJOiZkZhqjH952exJc2cq7Aw+y/c8Rl/A4JqxtV/KtnBLcboyHdPKGJU2t+
	 4swT/hHtJeK5M8gZO2KXklB/707y7bBTWDshtVx3MdGmV7VXkmEham26MDkIJb0Xq6wHC
	 0P/gC9hQOShdChJI2l1Y5RWKivdKLSJTHM7C6cHxYafHlRxZetuo3RXPZfr/xPO9u1Ile
	 EBZt9CUxRwUqvmz0rVOyFZIvtJ1bK8JJ8oOp22bvOd/14b2mTnKS6B9D7Q4vqB623IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798037536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uuSts1wf+GUVsfScAiPYiDtQfPDKXz+5cYH2pWLDy/M=;
	b=TPj67AfEPL2tJbKL2Ohk61Pz8f602smvG9JzSiRC3Ir0vT698b038G9BE6y927b68z06
	 MHCjASgVY5yEa91gvKXCNVfhaSL8Hc2Zt6X2XVvSv6t84E53dMY+XiZWDU2W7bBkRIi+P
	 DCU+dLxQSaRG5F7iXfGKIDKWlS8Up9IC6P9C1nCABzJ20+aM6/Lxxd3J6PkAkikCQ6VwL
	 tC+YU5re2TppWjMuDuT1Y7h29b+DQ547PyahWLepWmghbdT52w3qLblHpEA4RnU4atdSy
	 S50WoCmZq5UWfnbwp4JCoymSvYYvOxXm/Uyz9nlEKuz64RWOBQGP864j0EX6P1JynbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798037536;
	bh=uuSts1wf+GUVsfScAiPYiDtQfPDKXz+5cYH2pWLDy/M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nTRjPBAVhumTigtXOMaHbitiopxGMrwO20SjDGVvLX+V2PycD0RSPnnoiztudjcjf
	 XJZfTxS1KDxuNE0nTfdnN6DFgqeyAbzYeeGcxotk9I/IjMHt7dUh51rieURpVu/gwa
	 MbRclDPg9YnkSmzDyQp7AjxmAVLgzINv/9aZrpFnTJt1WNAEhQBzRQuArt+AfcD9VY
	 EKbZtMGvm3yCOPkUlJLxrUxo2/eQI4yGjSHRIyHP1BX8id5AGaY9+SqyaQ4UY9XkmW
	 IHeox4xqERIj0hCGMry1IXUmVgdoLt6X3uqml2fldnRCRMyaFWHIwXw6pjmLl04RfZ
	 L5JGXr6I4viRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0149A40B4E;
	Wed, 23 Dec 2026 14:52:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 937BA22D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 794F360B43
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nvYTZpE1IgCV for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:52:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7885560B3B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=X6rShIiW
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7885560B3B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:10 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso749283f8f.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798037529; x=1798642329;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lucv0JWZ7d4C8+MO597Qj0gL0wmKZF61XSVEjyJFkJU=;
 b=X6rShIiW0MdBuCO6rjoCmupYuvsFfWi315XA04vFkklstOV/FuC9hR0BUFpN5ecPyQ
 6F4AcbS3BmY/dcDsTEud3fWNSig8OGW4WaOwIM8zwiRMwCJe4NJM1GcUHAxseL0C3wvs
 UcV+yfvCdS1uvh8SL95rLeV8lXSRIG5/ZzrH0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037529; x=1798642329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lucv0JWZ7d4C8+MO597Qj0gL0wmKZF61XSVEjyJFkJU=;
 b=Mz4deMZHPFNfoi8/uiIVfrLGmxgeAD3pLE4ipRAUKixCue5jQzuq/zFPhapLiUt9GL
 esr019N1jg8KxMcGDJp55AWWGGP9DPCCvMW3wRCclYPoiLt0zacUygHjPlUKSB0alMEy
 175pZ2Yy11ehTOLE4a0R85KbFIB4Ge7o65YRR03IMMySlrNBQWnlfPjd30ZMJJJjypMh
 gDINicPIV5KVryzeU2egq5tUcXoExIdPKFQQL7PZ4X+iueyrlUAhY8b95CXOfnYKnSMQ
 1kP5aTC2u/rG3pPzOeIuNYLapkbPtvU09yA1kCLLBfE57RCC+8PovWfSn85OcabtpKI5
 Ik7A==
X-Gm-Message-State: AB4q+uGCM0LiJPxibgm6LB5X/pzPX44rhGVUK+/4F0qq5I2Ef+9keOd8
 jnplkgEHJ8yCfFXxxvwWgGZxu5Bf36sGurIVooKm7HzzyptZ8N6pgcjDj/0wrOHugMBvFlXGU+p
 FYI60Yaw=
X-Gm-Gg: AZFdTZc3FJ/3hceyXiIWPkfmQjSKvZtDglRSpp4LYnCpejCw3GHv8R59Mu4b9F8bOXg
 mrWcX+BewHAS+WE+j5VLxz+N4HV1/4sh+R8D25+9h5Is5Y6rp+7fLHBxg4zDvyBVQwNMjRZsL8y
 vRTx4TdmSHUvqEYPWGMcVaEah4aCXw0DqajCrjEI/QU2Ff/YDXW9JA3fJmDmBi48v5NoTwrpG5L
 DkPEos7D74wX2g17TqtMTzsR0wT+hfiH3S7zySh66qTHE0y/7aq3cYe+hRxhnR/iIlT4AhwrsMe
 Lt1fb8vIBDkIoeBH0fqJksDCuTZFq3xNH4ZJJOLg0lXgIP+uNfZckKrWiPrwkLN1sOgh4ReZ3tw
 5K+HsWHKAGgXoDQwTOenvKUe6mygxAzSQkJIqKQVpkVp4/jPurpHTBVLtGTHeehWPV7tBSKRA55
 xrT9CccH3OZhX8zgNG2v+yknKfUThK1zPKp2uqEtLsptEzVUAIdZTRSkZgxiZahQbwc+PTmq1L8
 /PZV9RHBNP4uqIHSkwQ+0FP7LVwcXa1o/fUT60LAxBPrfCGT0hTv1QkpZz17hiaCYnZg0tcSAAd
 SG8hdR/LXghb4mY37f7820obdN4zTpbUziFyB2kOuuhWuPhNNvtml009/A4pf3d4F8dvb2cppyb
 e6dtq6/UUaz9afoM2bENFCJXboThpMQmOwL5GH5IFbpH3dnaCjAvp4VP/cQ+bYguETCPecvo/Fj
 CZ9qHwq7H4JO1QjZog8cHvkyfywAr95k38CvsHrkHK4+pMFGtqWg==
X-Received: by 2002:a5d:5f42:0:b0:4eb:d1b:e511 with SMTP id
 ffacd0b85a97d-4f00dbfa01emr9872913f8f.48.1798037529287; 
 Wed, 23 Dec 2026 06:52:09 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29884135f8f.30.2026.12.23.06.52.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:52:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 15:51:49 +0100
Message-ID: <20261223145152.30176-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
References: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 2/5] package/uboot-tools: add fwumdata target
 tool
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an option to build and install the fwumdata tool on the target.

fwumdata allows to read, display and modify the FWU (Firmware Update)
metadata from Linux userspace, similarly to what fw_printenv/fw_setenv
do for the U-Boot environment. It can be used to change the
active/previous bank indices, the bank states or the image acceptance
flags, e.g. by an update agent after writing a new firmware bank.

The location of the metadata is read from /etc/fwumdata.config, which
is platform specific and is therefore not installed by the package: it
has to be provided, for example, by a rootfs overlay.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
---
 package/uboot-tools/Config.in      | 14 ++++++++++++++
 package/uboot-tools/uboot-tools.mk | 11 +++++++++++
 2 files changed, 25 insertions(+)

diff --git a/package/uboot-tools/Config.in b/package/uboot-tools/Config.in
index c99ab9825ef3..bd066fd5a50b 100644
--- a/package/uboot-tools/Config.in
+++ b/package/uboot-tools/Config.in
@@ -104,6 +104,20 @@ config BR2_PACKAGE_UBOOT_TOOLS_FWPRINTENV
 	  bootloader, which allows access to the U-Boot environment
 	  from Linux.
 
+config BR2_PACKAGE_UBOOT_TOOLS_FWUMDATA
+	bool "fwumdata"
+	help
+	  Install the fwumdata tool on the target system
+
+	  The fwumdata tool from Das U-Boot bootloader, which allows
+	  to read, display and modify the FWU (Firmware Update)
+	  metadata from Linux (e.g. change the active/previous bank
+	  indices, the bank states or the image acceptance flags).
+
+	  The location of the metadata is described by the
+	  /etc/fwumdata.config file, which must be provided (e.g. by a
+	  rootfs overlay).
+
 config BR2_PACKAGE_UBOOT_TOOLS_DUMPIMAGE
 	bool "dumpimage"
 	help
diff --git a/package/uboot-tools/uboot-tools.mk b/package/uboot-tools/uboot-tools.mk
index a85cd2d46989..9b942ed539f6 100644
--- a/package/uboot-tools/uboot-tools.mk
+++ b/package/uboot-tools/uboot-tools.mk
@@ -63,6 +63,10 @@ UBOOT_TOOLS_MAKE_OPTS += CONFIG_TOOLS_MKEFICAPSULE=y
 UBOOT_TOOLS_DEPENDENCIES += gnutls
 endif
 
+ifeq ($(BR2_PACKAGE_UBOOT_TOOLS_FWUMDATA),y)
+UBOOT_TOOLS_MAKE_OPTS += CONFIG_TOOLS_FWUMDATA=y
+endif
+
 ifeq ($(BR2_PACKAGE_UBOOT_TOOLS_FIT_CHECK_SIGN),y)
 define UBOOT_TOOLS_INSTALL_FIT_CHECK_SIGN
 	$(INSTALL) -m 0755 -D $(@D)/tools/fit_check_sign $(TARGET_DIR)/usr/bin/fit_check_sign
@@ -101,6 +105,12 @@ define UBOOT_TOOLS_INSTALL_FWPRINTENV
 endef
 endif
 
+ifeq ($(BR2_PACKAGE_UBOOT_TOOLS_FWUMDATA),y)
+define UBOOT_TOOLS_INSTALL_FWUMDATA
+	$(INSTALL) -m 0755 -D $(@D)/tools/fwumdata $(TARGET_DIR)/usr/sbin/fwumdata
+endef
+endif
+
 ifeq ($(BR2_PACKAGE_UBOOT_TOOLS_DUMPIMAGE),y)
 define UBOOT_TOOLS_INSTALL_DUMPIMAGE
 	$(INSTALL) -m 0755 -D $(@D)/tools/dumpimage $(TARGET_DIR)/usr/sbin/dumpimage
@@ -117,6 +127,7 @@ define UBOOT_TOOLS_INSTALL_TARGET_CMDS
 	$(UBOOT_TOOLS_INSTALL_MKEFICAPSULE)
 	$(UBOOT_TOOLS_INSTALL_MKENVIMAGE)
 	$(UBOOT_TOOLS_INSTALL_FWPRINTENV)
+	$(UBOOT_TOOLS_INSTALL_FWUMDATA)
 	$(UBOOT_TOOLS_INSTALL_DUMPIMAGE)
 	$(UBOOT_TOOLS_INSTALL_FIT_CHECK_SIGN)
 endef
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
