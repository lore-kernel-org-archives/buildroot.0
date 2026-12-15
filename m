Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B016B606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 10:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fXpBeF9t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqyLHcwc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD4E3608D6;
	Tue, 15 Dec 2026 10:19:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FIxweKKIdG32; Tue, 15 Dec 2026 10:19:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5539607F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797329974;
	b=mnVHERtQpccC3oWY2Y+IlV90xuDZ1qu81lnSRxx28cnstNvSXRACJnGdZ5TzDnd7cvxi
	 mr+M/egB7elOsoixLEydVWa4QDuu/720lPr/W6VEXRZgLhcqF8+p7+JCY9+yT3C/t3ER4
	 OvcmzW8bDlgakW4mvYX0PLbrIOvTB3CWMcYns50XGjWcfZWQBmFFCnD89g9JUjuisfaQ+
	 Ad3imrYBMHnF6P26ozb3g6A1geJGQ7wqhvMO4B6wL/NBXssfDdREsYEd0wXL1szK+FCnP
	 GqA01LmrAdETaFOfTXydhumQrOcOdy/EWYXa67kF+cneNK87LSuLohwLE9YsjfThW4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797329974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=etKmsUgPLw0DUaKZPn8MDq7K03dgCG3aZ6rl7fubriQ=;
	b=Uz4rn75OCQi5RE6UlC5ruTn1KIqL3eAGRbk+Vb7Zc4FnfdVE+L2ztOghsrxeseI7kldV
	 Uka8Zi4U3D2drAgzrpsHWYq0PWwosCg5un+qxCmuzlARk7POlH1jJVRQc1JlEoQJC56ib
	 dQqCDVKnd2SFzbrVYc+naJM1p6LGS89Y2ZpQl4gqh2DOmabA5oYOYC9+Cx177YCPRcjmE
	 5259EOdTO9NcrViUuABO7EpoXfP0HVhgORLj776iBlLoFAV/+ZMNi+fSyUReFXA2t3Fyd
	 bAqUJ8Npr10nZWTadzUlqvVgVYM18x/0byPnXO9L2ML9mPudNlvgetmgGtz+zcSCIxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797329974;
	bh=etKmsUgPLw0DUaKZPn8MDq7K03dgCG3aZ6rl7fubriQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fXpBeF9tImdgcarbInyOhuJ8wIM+fDZ1P/aPWiJ15/E1Pye9OBoYufDSuVXDeAYid
	 aehQsc46KsJDUHuoVapjg8M47+wlIjE1K5tPUfzqsFOw5FjgQLQhf5HlsJ96jJkTj1
	 npjDwnFaLy5KzYH25DmrvygfFk1Rst5u/q0b0o/NdBqg3pFbCAMoEPC9fWF3b8O7eU
	 TBzwhNu6XJl5kmjHRtaPL+IGcHQV7QXAlLHrKAuUZbDzQRJxmrNI87o8Rr51msy+2A
	 M2ApCah9nGXzaE7ZLnYfR4yMYV00cEd22IR6eXnPPODWUh0wrpb7uY9Bohpj/PW/Xl
	 FLkBj62Qhpz1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5539607F2;
	Tue, 15 Dec 2026 10:19:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4CFF364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 10:19:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AF7780D73
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 10:19:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9PTstPJ3DX3p for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 10:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC69B80D5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RqyLHcwc
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC69B80D5A
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 10:19:32 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc1ec9e134so3331625e9.3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 02:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797329970; x=1797934770; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+2fuhbs+0vpuZ9hPf8Vp5BbE6Fz+k9wG6ouE579zrWQ=;
 b=RqyLHcwcQ4BfQNwbrO5vmnmxmyDmr4RP5OrAo2gE9CtwuwtSnY+prOmOB3mjil0LgL
 00maPB+qMv7GzJ+719WQPVcwH86orikwlt3+RKBAGDF3iEtEp/0HQne8JrR5IdNQ2C4+
 rvhdCREvLh1mIXzTwSJ7lXUfhxnUB46/jECfKxP5jN6k3LfVQrb38PtLoDCfp04HSCpQ
 LXTB5fwWCyixHmZE+dNVSIRufYdxBVqIsqDizgNG1Tr0ZZitPzyP3JYviJ+GjcGwQY7h
 I0BdOHMA/98doFerXcqAIDaWdOnHeP3SJj5OKvtsy5klZcgad6hOCz2rfLuPu2Lmm5/M
 U9Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797329970; x=1797934770;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+2fuhbs+0vpuZ9hPf8Vp5BbE6Fz+k9wG6ouE579zrWQ=;
 b=rXBNOn9HUQk6yRULNs9HGBUzA8/BKFknM+kf6X+tBVmWCSWcb/sPQl83MF544U9qgu
 3OqNTu/YKuBpHr9hFx6hQaark68VaqPZiZa0pQNcpRpqrGtryAnxGutL18CZUarFdviC
 4mOyfVi+NiFfN2R5Xo+AvUA5ov2P5qhwAbDlrc/1RKnf3ixk/G7AQSlbsxL0dczJ3P8u
 EIO29Hz9eR7Tv4m2ApDRKdbs17nn1dYWYMrggynL2wtqiLFKqRO0BtK/uSTjcK8Hz2km
 kNmXziPz4V8Ue90n6PaKZDx8O8egzn4Llo+ktz9KcuQgvVnEbL9LvIddx8mWcWwrlFAb
 3+DA==
X-Gm-Message-State: APuU4Z+QOmnHWazZFa7WeSEsFTKrAGMXPY5yrubFp43hMgCc8KzjAMIz
 YgAn3GiwmMG14KkYih3lX2cs6vyhBn5mSuaSj+MbkQ9VuEw1N2hCx1oHcFtEog==
X-Gm-Gg: AZFdTZdHIbUnIh0/57pF5UZpFBspJbrjcKWwAUGG8C9r/ie0X5+CF03bLBrYhX1gHHz
 vNJSMmzf39Aprp3tZq/yerot/a8MHTOhkgUhTywiO0rFZa7E7tH9v5plD+Ke//BwqcIApjxVVGe
 nSEjDEbDpu771LAlmStptKS+59UX1kAf4PxY633aE9Ej9P+LRkFva2KUUbGp37txOcgPfTmY1PM
 4l3lD11IqlC8AAkcFHggYCscWvWWNplMSC8t1J/47W2GkqIJ6/vK4Iy7VjsWjbexaJCgDGlXUsk
 ARrdPhcrfxSZgPTFJ3O4jr0la55VpvzltLLtR4FHUlsFLm0+QGcqkcqeH5xGT4fgf4tXkH/qVjw
 NPukBCZ3I0mfIgqLP5qXX21DFf/R2BEV575Aq7ItgTGNftsXGPgZ1UmEKUOA1eHSaXuLS+ak+zN
 jfzdsTga54iIAMiN0qqW4TGAi6Q0NYX0L1S0eulLxunSAb07TSYqKkUOCbbnjnsrlYNpaPABmx6
 trsWdj709swnlkevcGsT5UQv2Dkx7JfYXl8CqJm2dcTgRV3Eo2pu56RffXEqeUKSO57c/FwMk+y
 ALu78tjrX6cpKWtNUDZlyX/PH24qRKRiHB+ktetHruqROMRrs3DgSX0JUfL6uaSSSU21prQIQ7X
 g
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bc368dfe08mr175000265e9.32.1797329970323; 
 Tue, 15 Dec 2026 02:19:30 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c55dsm65321445e9.3.2026.12.15.02.19.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:19:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Tue, 15 Dec 2026 11:19:28 +0100
Message-ID: <20261215101928.108633-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/optee-client: fix the S30tee-supplicant
 stop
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The init script starts tee-supplicant with "-d", so the daemon forks
by itself. Neither tee-supplicant nor start-stop-daemon writes the PID
file, so "stop" always fails:

  Stopping tee-supplicant: FAIL

Run tee-supplicant in the foreground and let start-stop-daemon create
the PID file, as the manual says for daemons that do not create one.
On stop, wait for the daemon to exit, then remove the PID file, like
S01syslogd.

"-d" made "start" wait until the daemon had opened the TEE device.
This is not needed: the kernel queues the requests of user space
clients until tee-supplicant is there.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/optee-client/S30tee-supplicant | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/package/optee-client/S30tee-supplicant b/package/optee-client/S30tee-supplicant
index 8a605dbe5f..135476a10d 100644
--- a/package/optee-client/S30tee-supplicant
+++ b/package/optee-client/S30tee-supplicant
@@ -3,12 +3,14 @@
 DAEMON="tee-supplicant"
 PIDFILE="/var/run/$DAEMON.pid"
 
-DAEMON_ARGS="-d /dev/teepriv0"
+DAEMON_ARGS="/dev/teepriv0"
 
+# tee-supplicant does not create a pidfile, so run it in the foreground
+# and use "--make-pidfile" to instruct start-stop-daemon to create one.
 start() {
 	printf 'Starting %s: ' "$DAEMON"
 	# shellcheck disable=SC2086 # we need the word splitting
-	start-stop-daemon -S -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON" \
+	start-stop-daemon -S -q -b -m -p "$PIDFILE" -x "/usr/sbin/$DAEMON" \
 		-- $DAEMON_ARGS
 	status=$?
 	if [ "$status" -eq 0 ]; then
@@ -21,13 +23,19 @@ start() {
 
 stop() {
 	printf 'Stopping %s: ' "$DAEMON"
-	start-stop-daemon -K -q -p "$PIDFILE"
+	start-stop-daemon -K -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON"
 	status=$?
 	if [ "$status" -eq 0 ]; then
 		echo "OK"
 	else
 		echo "FAIL"
+		return "$status"
 	fi
+	while start-stop-daemon -K -t -q -p "$PIDFILE" \
+		-x "/usr/sbin/$DAEMON"; do
+		sleep 0.1
+	done
+	rm -f "$PIDFILE"
 	return "$status"
 }
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
