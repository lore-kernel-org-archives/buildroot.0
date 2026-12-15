Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E2B606A322
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 10:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kn8NwbS4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEAiFB24
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F04A6081F;
	Tue, 15 Dec 2026 10:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EzS6uVnjtG_V; Tue, 15 Dec 2026 10:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 51399608D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330301;
	b=hX/oZwUNyeGe9QkRIjzThMWFlBz32VEpXPx7LIs/QLMERtjuDWMAGllsqbAgkWa5wxZq
	 Hw2sWz5yn40yBsRchZz42jXnLmCe/cAMHCI80Za/V09srfXtD4ruG1phy6ZERw/94eSpe
	 enDE/yiyUuxTiuof4d6b6To87vcH4fV2bi5ceyYJa6kLNsQeg5Xb/Kd3xS7/mJPeVk/zx
	 Bwq4733CaFP9TUtrVd8lo9CgzBi+xjLRd+sI4lr+wSXor5DZwUEFIevzRqxw1OzOV8EFt
	 dzl2dh5EgNXRpioBPWxD6Sq2PZZs7KvzcbnIHdpMpWBAhTf/7R/d4QDnlyyMG7hejUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/ttwzZ4o+AoeGJzS5Fn1AzO5G44KRuGsaoFqwSU1mkc=;
	b=f+hM3HNiQBgVpZcokURTYdCasquPrOkYDnCm2MSrxlsyrG9Q3kzwo9QFGytbY6IOZm2+
	 H7qos46CqSrhkA2kiIWqkJlhWpN0vGaygfyhX3zsEpwdLdZi3jZHFMsnGuS4j+BucMAH5
	 6YzZZJuqZhJDZdzgIv8Q69TzDQF+PE5cbSZELHqiSWlFLae5qcVqGxOkhRyMPaU+tiK9E
	 an1S3nwafwMnlarrOhgje541E19BEVD0P+72m0hDHzFmBxCHnza+jNH1V0X0Yk16AV9YD
	 vqS/AS3p/MD9Omq8IBUON0uxj3fA89e6PIyq+04lj9jvwtOrfouMZn8TdgB8r811JqA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEAiFB24;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797330301;
	bh=/ttwzZ4o+AoeGJzS5Fn1AzO5G44KRuGsaoFqwSU1mkc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kn8NwbS4/qhHCdp/imEFhURn1qM0VYUnwLcdvotIJaRobPtgWZExVEPvAWLmGgAhA
	 aAEHpZ3jBD0Kr1VIrTzMBMi/X0+sZr4h3IFSFJXAxWB/FlbgIiF1yHY39BBFu8ePG7
	 gEXY+1dEuhc9wQAg09vaujOANTHEpLDda575AoaEgtZguQVYlJM+CANXkolpcWdcj6
	 GY+8b67SR62ov/hh0CR/zus592tsO8WRHZk2qpK06f3dm3G/iXEiShw3OG9LrMISjx
	 Czso2xMiP11hM+GbZgeSFzwYhLAKvhCaGt8SCpzt6gGp68okGjI9OG/R3R1vcq+14k
	 y2dFR5DhiejIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51399608D6;
	Tue, 15 Dec 2026 10:25:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 38055364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 10:25:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 29A83608D6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 10:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S-fCuAiu5DvJ for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 10:24:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 14FC26081F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EEAiFB24
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 14FC26081F
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 10:24:58 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so4824195e9.2
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 02:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797330297; x=1797935097; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vifkn9kVmoOygjJthPhYoYe6HGMnfdbu+jXcC5dU9z4=;
 b=EEAiFB24j/BGwNZp7j9Ym/pV12Wos466uOEQ7QfRw81UEpzPG+VKWrPIZ9PSg2op3K
 YPwx2bY2cuWVx8iSTvcYbSLn6ZwdRQY7E5NkQTesw/Z7tg5gV4TGSsrbBZWv9QJJnWoy
 yPIkkybxdSnk/VAcqZY3oU0JAPsXVYA4UWECrbwvJIHK1/sCF72gNrteBMQxU2f7e7Uy
 444Af9X+Eq85304RXjvA5FqtHctIP0HIsvNp531j+M4pRf0ptIxxUyk0mYWfW46TpIAc
 KSTcDD6voUS+RPmqP5OhUiYuTd5vFAdSlUbX0pG85Y1cKjebyemAfhaOKas+zwjYnulh
 87tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330297; x=1797935097;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vifkn9kVmoOygjJthPhYoYe6HGMnfdbu+jXcC5dU9z4=;
 b=mcX8uzee1XDq4qwc63mSkREBaqLgDObtwri4niJMX37XHcx/1JEjcnmkLf0rVjjxoA
 8SPiUhiNsPuOeJ3Dx477W1if+g5bjwbSB5uHShfPi2HCbGI9SHxn2D6pD9+JdAZB+Ots
 4huRXohfnHrQbL+uWVxlm1rBI/CemptgJKrcU2yIkGaxMKDxQURqxwBqoAsS0yVsxM+R
 CV110pqh8X6rxEZseo94cu0Hx7ciQR5UeKGnZS88YkAbTHYiO2MwfYDECa7dRK5vdhSn
 HzgQ05JMkEALpAs7B4XHW7+LOC9UsuPXfYPBngDL4ALTdJtJ+n54vCv9m+sYEUELBrfR
 wNpA==
X-Gm-Message-State: APuU4Z8D324PXEUFl0Cnte+RdFtM/I7F6HR6Dx/Pd/5cWGcWZNd+zQBA
 BdCYS2tTdUNJc6BmWXG+/lg9wemC16U3TBxhARv3dI2cVllJn415KCEDdgOPoA==
X-Gm-Gg: AZFdTZezurxktVA9I1NmN/d0vGmz183RFV+adhTKoILU59PolCSESxBzlX3ZsUxeUUZ
 5mYew61xGpzu0HJyUo8WwLE8stnasEm9bxMBJj6gO8kywBiLWENEOnNOYKZmkwt78Bs4qoVcCqZ
 ZXXhdotJ23YgjtrKf1EdTjd2PXCCeFTkd1esTI2W5XfeAN84opb1EPZMSOOrtFx/qZITBRdL858
 pMEIlNR+zwLD3HH4PnZp31vmkJXi/dGx7dA4Bi/j+AStEEZaBCKEdP3Vd8hcwMdjKTaD2KnjyEj
 7M7moFeNeS3O4KzTflrUhEqHaSizF0neLcy1OsmZmx5FF+dteViiG3L06AmAfHXZSu2DzivwxhP
 6FiSK5CR153AAhQ+nBlMTWq/flC2N6GQsQCBQGpy4Zo+X8WnYKKdmYn3zOtBhXDVoQ+2K1G/jng
 IH6xDYylfWxMbN06OFw84J9JI9bdjdCe9xVhD6NZIzgfNAr88JascOmWM4V+DmPGR9KN/C6fef6
 YqAlyfDrla8C5GiVmtdkJWRdy5c7hlXh2VyxZWj1yG2Twj5HHpW3qRIyeyH0Jg3Zm4ppteR7BBU
 aPyK122t/sZFYYXEuihCrM+m/xQ6OZ03HxwDRwv1yWPtiHy8TqkXhhiWO2bUcMhCzTj2a2GJnfI
 =
X-Received: by 2002:a05:600d:8641:20b0:4bd:8f9e:f225 with SMTP id
 5b1f17b1804b1-4bd8f9ef40dmr11638895e9.2.1797330296804; 
 Tue, 15 Dec 2026 02:24:56 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm44168485e9.13.2026.12.15.02.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:24:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Tue, 15 Dec 2026 11:24:54 +0100
Message-ID: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/optee-client: fix the
 S30tee-supplicant stop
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

tee-supplicant is started with -d, so it forks by itself and nobody
writes the PID file. Stop always fails:

  Stopping tee-supplicant: FAIL

Run it in the foreground and let start-stop-daemon create the PID
file.

-d also made start wait until the TEE device was open. This is not
needed: the kernel holds the requests of user space clients until
tee-supplicant runs.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- stop: drop the wait loop, remove the PID file like the other
  scripts do

 package/optee-client/S30tee-supplicant | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/package/optee-client/S30tee-supplicant b/package/optee-client/S30tee-supplicant
index 8a605dbe5f..ec7987505b 100644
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
@@ -21,9 +23,10 @@ start() {
 
 stop() {
 	printf 'Stopping %s: ' "$DAEMON"
-	start-stop-daemon -K -q -p "$PIDFILE"
+	start-stop-daemon -K -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON"
 	status=$?
 	if [ "$status" -eq 0 ]; then
+		rm -f "$PIDFILE"
 		echo "OK"
 	else
 		echo "FAIL"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
