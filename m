Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251C8606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TXq/UxKw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A24EF6062B;
	Thu, 31 Dec 2026 13:39:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OSFSXqcMIL4l; Thu, 31 Dec 2026 13:39:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4E5BE60707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724343;
	b=qNDnChZAJ5s1QjtWdUnDFpX5gQgENk9xTZCBi/bVg75mkdzbv/8B6vVYMjUoanb0rEqh
	 zFW6OZ8AV8BT24GqjIO4FoB8Q8Gcrm75g7GSgX9qQKKjiLS50LusTDW3vyF5XyhF4+cSK
	 lqh+xeyoJ/fcMEQRVIKeSISap4K/T9LkduG1WNvH+/djboh9sfdi2kgGMm13lwkLmKf4W
	 sxlrQIBmurI0UN0OKzH+skz5TzVPVsCgAhPTXadc0jiEKeMijd3ium2YX4gOyRAkyOzFH
	 0V3n8300XtoJOKSkG7Jn5i24KXuJ7bfyiiqqt6qKi5C56B54NvGzru8MY8JhbWztcew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=utfXassdVFsDHAlSubq9mo6U9QEcFrqarzlkQC1VA7k=;
	b=HQIBTlXKElbvVpkT4hywCH6OZRk61fjtgHOZ8IoGiB3swl9+PZhB0bnRGx+85yFt6Mgf
	 sq9n5KWrnRcgoZWED78lfV/Sgm2Gh82ejeYTv8j8hYtXtBZG1lMS2h/gBOsGTMeyVa9Qr
	 5JdwL5sS6JBUgFce9U3/VfbaC1shT47WzQLSAps44gyLw25DWJkmUKdC8awfkGGWyCkzq
	 Pt9CHW3imqBxm4wfgVLXl9avNG6iVi5hg/lc/aTzlKX1jFkuqww21RXNJG1MIedyyddSS
	 4KUc3J69Hq3wLRYwhnhOilvllYE9l1gqAUx2FEoo//KieDeMLAa7cnck5WwUgxjpTOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798724343;
	bh=utfXassdVFsDHAlSubq9mo6U9QEcFrqarzlkQC1VA7k=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=TXq/UxKwJLBpNFAwxa0FnC55pPAIE0vkknUfc7NPAdDKiMUouz/HbMLr3kd6b1+vk
	 WKy7xPY4IQqWhaRTe3nS3eQ70OiniBUxQmz1oqJ9BG6uvMlDXPXLEeshJdB/WLYaRb
	 ImJSMSY6e9lHbY3/v+pTqdJGJuCNcRku00xhnVGQFDxvRL8w8kcJ7W8ZZNcwZzy3Cq
	 mZHeFp1D1Ck9hRXi1ikqB1SEd65RzFp+oZyfzju4Dk38tVm/ga4dFfJOtj5/ofk5Mn
	 Lv6D3VQCB3K9u6sbN5Nd24Yr+WNtNFp3SFJ+4exJ+To0UAaaSwCe8QX9dV3/RdtiK0
	 1CZQbfz5RG2Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E5BE60707;
	Thu, 31 Dec 2026 13:39:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A85FA43
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:39:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D7284061A
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:39:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0mAKplCnYOAC for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:39:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2132F405E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2132F405E6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:38:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3FD6E4E401AD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:38:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0A37660343;
 Thu, 31 Dec 2026 13:38:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BDA0F11550051; Thu, 31 Dec 2026 14:38:55 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Joseph Kogut <joseph.kogut@gmail.com>
Date: Thu, 31 Dec 2026 14:38:52 +0100
Message-ID: <20261231133852.168594-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/at-spi2-core: explicitly use
 dbus-daemon as default bus
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since at-spi2-core 2.59.0, the default_bus Meson option defaults to
dbus-broker instead of dbus-daemon, and if /usr/bin/dbus-broker-launch
is installed system-wide, the Meson logic thinks we want to use
dbus-broker, except that dbus-broker support in at-spi2-core requires
systemd, causing this failure:

  bus/meson.build:85:4: ERROR: Problem encountered: Systemd is required for dbus-broker, but use_systemd is set to false.

Explicitly set -Ddefault_bus=dbus-daemon, since our current packaging
of at-spi2-core only support using classic dbus. The package can
always be improved later on to also support dbus-broker if needed.

Fixes: https://autobuild.buildroot.org/results/5a90b18da0cfeefaf37217b70d91ed96792801cf/
Fixes: 7d69f163032481cbf5c2a99dcbba050b215d69c0 ("package/at-spi2-core: bump to version 2.62.1")
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/at-spi2-core/at-spi2-core.mk | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/package/at-spi2-core/at-spi2-core.mk b/package/at-spi2-core/at-spi2-core.mk
index a1e17a6e5f..2383a63444 100644
--- a/package/at-spi2-core/at-spi2-core.mk
+++ b/package/at-spi2-core/at-spi2-core.mk
@@ -13,7 +13,9 @@ AT_SPI2_CORE_LICENSE_FILES = COPYING
 AT_SPI2_CORE_INSTALL_STAGING = YES
 AT_SPI2_CORE_DEPENDENCIES = host-pkgconf dbus libglib2 libxml2 \
 	$(TARGET_NLS_DEPENDENCIES)
-AT_SPI2_CORE_CONF_OPTS = -Ddbus_daemon=/usr/bin/dbus-daemon
+AT_SPI2_CORE_CONF_OPTS = \
+	-Ddefault_bus=dbus-daemon \
+	-Ddbus_daemon=/usr/bin/dbus-daemon
 
 ifeq ($(BR2_PACKAGE_XORG7),y)
 AT_SPI2_CORE_CONF_OPTS += -Dx11=enabled
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
