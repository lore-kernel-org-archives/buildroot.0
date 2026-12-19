Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DDE606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kjuz+Dei;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bgzbgsBl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3065040CCA;
	Sat, 19 Dec 2026 10:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iS6ff627jv26; Sat, 19 Dec 2026 10:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5C077411DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676007;
	b=fP+A+HE5zjYBwNy8PDoPB51PBYkz0+nIkqSWOIE5kUag/+bPH3wKIgo1D4iV1/MEPcE7
	 phWr6Sbn24+a5fm9ietUuy0vc6SP86gDgUBV82/mAAKNGiwx7ue6QCjwo+aevJiZk+UGo
	 Yhudpl6cFn6woF+Ig96C+FJ2cXtBEyUtgLJ8yr8t/cScfPAa3duf3x1TtjEMf+ZqAaTBO
	 ax3poror3LMjtOd/fB5GJ9MDBvGqKxkdGasN6ICFCa7okCDKFPInTyMDiCJZ1EHRhFlZ1
	 4od3KxImMqF0s/1sWL0TL83dhCy96bPRzJuo4erqK3Q81TaLyg7c48DwWTRKmZQ96EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ksXgvcYFRduJV3e9ZLKrNYgCgxecr2Xkisf3xNMnAbg=;
	b=gDT4HIMbFcA0lcBB6WP1RypGOdw1IavUz7FUf0YRwlz0kedodmcUZuIlKZqeAvIbenS5
	 7Uhm7WCoeDybpislCSxkqsT7LwMVeB7DOZTtw/Nims22amBcEE3qrSOGVVTCwxruAIeXn
	 fAdGkZoqhM5/QFdswxt0MqPE0NKu6T/5CFhznqWxyHb82+t5pEuL2Z0vEtxMNqwGyy8LY
	 SwOPaOsj6RLHjrMDau1ZfeJ3FciHUbvC3aeowaoVwqm4j151JvIaQjXvDL9nwmMielK3s
	 qIdBM7f0vYZRg247eLSSpj9tLV5cMZI7oI/sUfszrPfaCEr+KXaDQMWxaO8qXTe3qHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bgzbgsBl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676007;
	bh=ksXgvcYFRduJV3e9ZLKrNYgCgxecr2Xkisf3xNMnAbg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kjuz+DeipomSsQsGDYgWha1IkDk4/sU0AhrOWrUii7cxXUH082BIDAQOqmlFoJO2b
	 xS7WtFZs/Xor3JzqGoAk3ha65bP/Q7B0QQBPxTECz1im4kK/lbOzMUHMJMwN8pjAeA
	 ZGXT/NMl1nESLfY+ml+KLZAfRzstnWUnWM9ICN4x7r6lMf5ULWFHk42b8xaKxO3XPg
	 V5Ru4yKxmICkX+uNKMFo6uBTGvk/8ilVKuc7dCxT93rQW9He7OYwdfsYVPIWf4cECM
	 I2FTgJ2nrx+fIZa4gFgnRwNP2gqDch5BXhaFcW5/s6wn/Z3hw/ZNDtuaD+WRAGp3aJ
	 1mhnPS5sL7SRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C077411DC;
	Sat, 19 Dec 2026 10:26:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A82E01A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E37D40CC9
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sjwYae1po1dr for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 779E040CBC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bgzbgsBl
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 779E040CBC
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:43 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ereExsfI9W4WdereFxMs4E; Sat, 19 Dec 2026 11:26:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676003; bh=VknD+jnmIDK0HAokFtukmV0wib7U/QpYH8wPxWpFdoU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bgzbgsBlMX7Pu7rHLEt5twNQoZL4gv66KZzon248KiokIyobqM9EePYwJCpcfNIdV
 deSNq103u1Z9n/oi3Kk2HJV6uSWKBJv10t7U49eMxfpu+XXaEa7OVidFre5Z9ORCLN
 EKYKBs6UFTpuKFAm8cuF15+rPPTPmN6jVyviTgWun2NWWZ2+7STEv1FpJ4P0tsXQXL
 zkdSShW1WamtTIow/tnWsH5S1yQeGbrbjH3wxKzuxVDLkHkKwYppIGfJe9eCFEHgmF
 XCf1LSfcz/F4dt3zQ5NLPPVxUr7p3OMneW1WVkriRFBX6ddLtKMld7fhGLV+DhRf0K
 od4TQo3AvHZiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Norbert Lange <nolange79@gmail.com>
Cc: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:26:42 +0100
Message-ID: <20261219102642.365987-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260126114246.410725-1-nolange79@gmail.com>
References: <20260126114246.410725-1-nolange79@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIYNWoyAZ/zCOE+O+QBDHFNdTu/PCPhwBqEo1pgVklrvUly5ldSkrb6x9AQrNTbiUzynuu7dzdJNVgrfkGWZI2posoYJIrT+tVmTdiyIUIjr4dUJA+qG
 z6rne8otdjMK3LxySaCyfqRDsot9vo5+6o6/4QEx/51diMuCFq+wSJVYpyvy5UIrLecGIh2YnRQccU3tvWm9keIwT2DYVs4SHtfQU/g0JOL0ZmtHVc+40l7V
 W6wcrrVdX/B9iZErn31wpQ==
Subject: Re: [Buildroot] [PATCH v2] package/dbus-broker: install dbus.socket
 for session bus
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Norbert,

On 26/01/2026, Norbert Lange wrote:
> The unit file for the per-user session bus was missing,
> copy the file from the dbus package and install it.

this does not build, in both cases (with and without
BR2_PACKAGE_DBUS). On current master (7f6f6680ee),
bootlin-armv7-glibc, BR2_INIT_SYSTEMD=y, BR2_PACKAGE_DBUS_BROKER=y:

  mkdir -p .../target/usr/lib/systemd/user/sockets.target.wants
  ifeq (,y)
  /bin/bash: -c: line 1: syntax error near unexpected token `,y'
  /bin/bash: -c: line 1: `ifeq (,y)'
  make: *** [package/pkg-generic.mk:365: .../build/dbus-broker-37/.stamp_target_installed] Error 2

> +	mkdir -p $(TARGET_DIR)/usr/lib/systemd/user/sockets.target.wants
> +ifeq ($(BR2_PACKAGE_DBUS),y)
> +	# switch with systemctl en/disable --global dbus-broker
> +	$(HOST_MAKE_ENV) ln -sf /usr/lib/systemd/user/dbus-broker.service \
> +		$(TARGET_DIR)/etc/systemd/user/dbus.service
> +else

ifeq/else/endif can't be used inside a define: the lines start with a
tab so they are passed to the shell as part of the recipe. Either
define two variants of a helper macro outside of
DBUS_BROKER_INSTALL_INIT_SYSTEMD, e.g.:

  ifeq ($(BR2_PACKAGE_DBUS),y)
  define DBUS_BROKER_INSTALL_USER_SERVICE_LINK
  	ln -sf ...
  endef
  else
  define DBUS_BROKER_INSTALL_USER_SERVICE_LINK
  	ln -sf ...
  endef
  endif

and call it from the install macro, or use $(if $(BR2_PACKAGE_DBUS),...).
The "#" comments also end up being executed by the shell (harmless but
noisy), better to move them above the define.

Other remarks:

 - with BR2_PACKAGE_DBUS=y the dbus package already installs
   /usr/lib/systemd/user/dbus.socket and the sockets.target.wants
   symlink (it is built with -Duser_session=true), and dbus-broker
   depends on dbus in that case, so the socket only needs to be
   installed in the !BR2_PACKAGE_DBUS case; installing it always is
   fine too, but please say it in the commit log
 - the /etc/systemd/user/dbus.service symlink is what
   "systemctl --global enable dbus-broker" creates thanks to
   Alias=dbus.service; since you also sent "package/systemd: also run
   preset-all for the user units", shouldn't that be left to the
   preset instead of being hand-made here? As is, the two patches
   depend on each other and should be sent as one series, explaining
   in the commit log how the dbus-daemon/dbus-broker selection works
   for the user bus
 - $(HOST_MAKE_ENV) in front of ln is not needed (I know the existing
   line has it)
 - there is no changelog for v2 after the ---

Can you please send a v3?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
