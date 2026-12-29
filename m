Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17653606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JfIBFFb0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4zN8Phx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3D25606B0;
	Tue, 29 Dec 2026 11:52:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BEis0M8J8Gdz; Tue, 29 Dec 2026 11:52:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E6A78606BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798545154;
	b=ayiXshB03P/ERDCzV0HmIWMXfFqyotK6uBVlqvLjx8TbMfKF1DnHHnFsvnl0jWZxRsep
	 JfCxuX0Yu/CAwvAahsD1XyYchEB/kTO6nNO13yGxVPf5gmen9T35bc0AFfgkgxkEieDC8
	 B05o8LQbH1HMe5k0GfYShTNn1zadNKDbIAW47QR0IWGCjcvfBhal+q75J+k41a2p8lD0v
	 Wi7+BLDlqPneJpa+A30MLDHGe7JmSZQ12wzJOCtEUPHoCsgJFlXEJzAp6fCEnMANRZYOj
	 ynDSCO36tW39DI4hr5rZbrhvya9KQRnTosxRctg7ofW7DipFeCcYBxowzepctjWcw1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798545154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FSy/gUSBtSx3a8eMmS+d9iyYuk+QfpBWsXRKVdw7sPc=;
	b=YhnRxIC0KI++vM1UZCSJXoFb6eKfi6HGZLTU6Qagd4xg2wCB8HUDPWJpfmgbGWAARYFL
	 KomgIi2bNUjTPwG+UuSaJsGklwl5YG9Pc0neCr/T/bMHG8dhub01O8gWxM+72wcPzfdi1
	 pIaHWQdMPQn4ppMjpnEiTfMo0ZSdeA74BhMgIF3lQ3m0aUu0Xb6+ddQSfHYP4YkLIa7H/
	 Ah5KpKMfcxkRp72dTqAq+DYSl7GW5zHwRwEYiy7/lDT9o5ohlNQy30RuX6G93Yh5B0P9Q
	 5vd+JExzmxepuq+Eeux3sK0cowQR81PG8V6JOEIjIqZcfQNXVccjSkJoXXRjZuaxyUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798545154;
	bh=FSy/gUSBtSx3a8eMmS+d9iyYuk+QfpBWsXRKVdw7sPc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JfIBFFb07BsmrFolOj4S/BW69wnh0mXF+CKKr2Ipoy6ggDyOVThFVrA+20i1SHFZU
	 nAhiFXh9r5vdNz/dgNS8CHA7EwKyd2koKkHj5ChLJ8WuvdsKr8X+9s/nuB2L3ieG/v
	 yTsjNNKeT/hLfzuWwYZOKr0RcCQ6br+3L5JfZSpGsqY+coaUUitDlzJZaDmvW9kRTh
	 jFArah/j/ywM66LSZzLTJdbk5T0k6H5WDngqxiLsZIpZYWSgxjBYMJNSRTZkVexGCR
	 DqgBMfboc6tfMqgaQdH5jgFg/RLbwllC7S4KLZZvLcx349WqiAx04oUo01awMWwkLz
	 1XRHK8ldYscoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6A78606BE;
	Tue, 29 Dec 2026 11:52:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BDB633D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:52:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9DB9580BDF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:52:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gjG8wjwbAhmV for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 667A780698
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=R4zN8Phx
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 667A780698
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:52:30 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f1540b4945so1834710f8f.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 03:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798545149; x=1799149949; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cvUI56C2Ws4gTlNQj4q8Wa16MDT4D6JwmU3tIvbesH4=;
 b=R4zN8PhxHXd49zxN8lRZFMxUeb2O5PR87keQhk8JQ9yHtfOYspfH6ARWXQsnynqn0L
 w2quGf9wI4V2VlxJfIvppMLGDvljWrdr+TCPrQtbkA1cJBlIuyGAJ05JZqspsMjbeIVv
 myFhAore3LxE5vcDkyISvLD5Z9+EyVqbkIkOiYBiqr3kfutBA3JKZyPr+el3GBO6lYok
 iZ7rbrMYSg4mD0ar2JIRlaz+q8oTdjfkzfArC7MoJOCLGuCXjRP/OePa5CnP4cok8V/S
 iqH0Dc+uRJnRzkDQ1y4v0r9aSMC+01HPqFy88Wc/8flNfD7Hsl967O2E7i7JS/ibJfy6
 KYLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545149; x=1799149949;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cvUI56C2Ws4gTlNQj4q8Wa16MDT4D6JwmU3tIvbesH4=;
 b=BeeVNN4uH7vlfLwQvlNLYnnwScvknsX7DY14trMw/GNnc4I1Pz7+/Ea8R0HhyXASj4
 Lh9wzjHGWRLbvOPkrMO3E3a7PRq3Ippea8P4pcYqQqDiJucxU2Y2uaWV8EWfI7wO2Evb
 iA0aS24X4tdAd0V1FBoL8vFnSKwqS/IBgmVhECnhohaetR1kfpL1Od9vh7QrdkdOQ40L
 bNjg1OhU42IOIeAXbrZUsg4P/xvqBdAGtKZW/rlxK5m74otFyxLUY6F2eWSo8KjSAuOL
 NGL8wSDZeQgJdGHjbvBuse1rW2hlX9T9RIL25N3YTx3rhf1o8G1hfN0TZ7OWCREOhwjU
 /TwQ==
X-Gm-Message-State: AB4q+uGN0YPfFHn82YsTx8H0tUeDDIKq4fjIPSKPx12uA+nPYW91c2cE
 Ty9DKvabdO+l8En5uBsAMHIff4+mQ8snNrRvv1+m6wiim/VCxc5C3q4WWa3PnvYB
X-Gm-Gg: AZFdTZesKh1IOwlEMdbfZUpl4Qu+JHlsjvOb17a7Dcfd9W8PHTFz59Do+whBuJ0rAsr
 7Wcr2ZkkNSADgSw3ECUIt9Sn+8vUrJv4DwFT4YZrt2y6YgaTpM3+vVpc49B/Y8U7c8x2fDgYKIk
 +431fcLSevVCuCe6iGJhMOF2Oxpa+NRnjCCs1HIvxoSh03L9fuzN7c2+Fh9D9ZqG36r8d5+ZgTi
 bvfUy457wMJDH2Je1goK4wJm8tJYuRolZYjrGrlZ21VYuI+PZ8SodrfVqwT0gZRL5Lw85+Jtbsa
 FrxWlOvR2BsQLG3meit2F9CbZC6+Ff2zZky8688n5SSpSl+K3L4igeDvahUnVF5YdeqmTiiB5u8
 2tE+p9rFXngzeZ/jv8KD2vPibxZE4P9ZMk2DJL2pm5PZDj6HiWUpfXedZYBETiI7a3pjOEqDLgi
 w4SDEVH5ItD9mZgdQIvq6mv0ZuzbIA+vV5jut2953IS1Y9PX2O6FGfSDX/RhG737z9sBA5g0InU
 vyFrn2EkHgZSk3u5K62fzZ5KPkw+Hr2tUkO/isKGWsj3WD/Iu49qqAd0umZY3sE6F+0S397Ohxd
 AnwbeKnAqufR1cZMCFlv2OYkBPdS2MWUaN8yaUZV+AjeCtrywa889QSwEeXbzkEQpNi9lC4N
X-Received: by 2002:a05:6000:2f89:b0:4ef:e174:88e2 with SMTP id
 ffacd0b85a97d-4f00dee9eb6mr35075186f8f.23.1798545148998; 
 Tue, 29 Dec 2026 03:52:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee7bsm46920957f8f.8.2026.12.29.03.52.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:52:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Tue, 29 Dec 2026 12:52:27 +0100
Message-ID: <20261229115227.3169324-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/httpdate: bump to version 1.1.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This release adds a small NTP server (-S) and Prometheus metrics (-M).
Upstream builds both by default. Add an option for each, disabled by
default, so the package builds the same features as before.

httpdate now refuses -s in daemon mode and exits. Drop it from the init
script and from the systemd unit: the daemon steps the clock by itself
when the offset is larger than one second. A custom
/etc/default/httpdate must drop -s too.

Release notes:
https://github.com/twekkel/httpdate/releases/tag/v1.1.0

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/httpdate/Config.in        | 15 +++++++++++++++
 package/httpdate/S43httpdate      |  2 +-
 package/httpdate/httpdate.hash    |  2 +-
 package/httpdate/httpdate.mk      | 11 ++++++++---
 package/httpdate/httpdate.service |  2 +-
 5 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/package/httpdate/Config.in b/package/httpdate/Config.in
index 8d3f2c7bef..57e9386b62 100644
--- a/package/httpdate/Config.in
+++ b/package/httpdate/Config.in
@@ -9,3 +9,18 @@ config BR2_PACKAGE_HTTPDATE
 	  successor of htpdate.
 
 	  https://github.com/twekkel/httpdate
+
+if BR2_PACKAGE_HTTPDATE
+
+config BR2_PACKAGE_HTTPDATE_NTP_SERVER
+	bool "NTP server"
+	help
+	  Build the minimal NTP server (-S), serving the synchronized
+	  time to NTP clients.
+
+config BR2_PACKAGE_HTTPDATE_METRICS
+	bool "Prometheus metrics"
+	help
+	  Build the Prometheus textfile metrics output (-M).
+
+endif
diff --git a/package/httpdate/S43httpdate b/package/httpdate/S43httpdate
index dc87bd0a24..083b93d719 100644
--- a/package/httpdate/S43httpdate
+++ b/package/httpdate/S43httpdate
@@ -3,7 +3,7 @@
 DAEMON="httpdate"
 PIDFILE="/var/run/$DAEMON.pid"
 
-HTTPDATE_ARGS="-s https://www.google.com"
+HTTPDATE_ARGS="https://www.google.com"
 
 # shellcheck source=/dev/null
 test -r "/etc/default/$DAEMON" && . "/etc/default/$DAEMON"
diff --git a/package/httpdate/httpdate.hash b/package/httpdate/httpdate.hash
index 10d524cba5..e60714963a 100644
--- a/package/httpdate/httpdate.hash
+++ b/package/httpdate/httpdate.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  bd1f07616c3c41a1c9b014a23b9cf0c8e2c38902a8a75fd7576e556b9edbb6b1  httpdate-1.0.2.tar.gz
+sha256  a36e8bebe5b10ab3409f965b9890a63526c3c777ba029f9ace5e8e995fc4f92c  httpdate-1.1.0.tar.gz
 sha256  cb7177d68741cb08ed1fade01b9f9cc7d1c56c0e96f3f6ab86f5b455cf99e44f  LICENSE
diff --git a/package/httpdate/httpdate.mk b/package/httpdate/httpdate.mk
index 5c5af7d100..a0241f7698 100644
--- a/package/httpdate/httpdate.mk
+++ b/package/httpdate/httpdate.mk
@@ -4,20 +4,25 @@
 #
 ################################################################################
 
-HTTPDATE_VERSION = 1.0.2
+HTTPDATE_VERSION = 1.1.0
 HTTPDATE_SITE = $(call github,twekkel,httpdate,v$(HTTPDATE_VERSION))
 HTTPDATE_LICENSE = GPL-2.0+
 HTTPDATE_LICENSE_FILES = LICENSE
 HTTPDATE_DEPENDENCIES = host-pkgconf libcurl
 
+HTTPDATE_MAKE_OPTS = \
+	LIBS="`$(PKG_CONFIG_HOST_BINARY) --libs libcurl`" \
+	WITH_NTP=$(if $(BR2_PACKAGE_HTTPDATE_NTP_SERVER),1,0) \
+	WITH_METRICS=$(if $(BR2_PACKAGE_HTTPDATE_METRICS),1,0)
+
 define HTTPDATE_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) \
-		LIBS="`$(PKG_CONFIG_HOST_BINARY) --libs libcurl`"
+		$(HTTPDATE_MAKE_OPTS)
 endef
 
 define HTTPDATE_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) \
-		DESTDIR=$(TARGET_DIR) PREFIX=/usr install
+		$(HTTPDATE_MAKE_OPTS) DESTDIR=$(TARGET_DIR) PREFIX=/usr install
 endef
 
 define HTTPDATE_INSTALL_INIT_SYSV
diff --git a/package/httpdate/httpdate.service b/package/httpdate/httpdate.service
index efacbadf22..2d73b8a251 100644
--- a/package/httpdate/httpdate.service
+++ b/package/httpdate/httpdate.service
@@ -4,7 +4,7 @@ After=network.target
 
 [Service]
 Type=simple
-Environment=HTTPDATE_ARGS="-s https://www.google.com"
+Environment=HTTPDATE_ARGS="https://www.google.com"
 EnvironmentFile=-/etc/default/httpdate
 ExecStart=/usr/sbin/httpdate -F $HTTPDATE_ARGS
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
