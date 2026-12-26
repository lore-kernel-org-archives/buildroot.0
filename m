Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476FD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nO585V1F;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZ0q1hEy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 235C88084F;
	Sat, 26 Dec 2026 13:54:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Hq1akTjX58h; Sat, 26 Dec 2026 13:54:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 29D5080998
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293257;
	b=Hyy49YPY1b3dxDt2BMu43Jm1kL+z2hKyqRp0ghtf2j3EGYb6BRyl2WBoE6oq6LAdNNeT
	 aa7sYY9lW4UlpOOcrPFe5qvt6LnYtgdnqY7l8xjr/AsAC674hI8e3IX5lOFejFAXHZ0JE
	 0AuXUuKr3da7axddmDDFCFl/zmhwvc/Heykh0pk3qdG96+E73YmSH8RZsAWJqmkuL+B07
	 mzX1TNgK5TIqvnvnYJSKnMNVo6QL2S9usEBxI6JFV0nLry5jFIP78kbD20LQt84MfaKG2
	 JuHp1EnSTkbhZ2VHufQ7PNKX3wPKvG3E2WUsSavAH0Ad8G7qyu3IklGFb1Jasye4k2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4EhkhfEK4UTKIS2l6sBSoyhzIXuXXwMfLUr/YaJ5wEw=;
	b=QiDroaPdGgGQFYjzWult7F4cW5jA7tAlACDtIFfVxZMWnvL7EYRQ53AM6YCakNMNFOFr
	 eQOht/tRLdEwyDAcDcentmjvIT7DY+35b6KH0AjKOZPr/93Ws9YpAceMCBw497XOvh4l8
	 LIcbuAxiOOEMwWrRcRYH0Li2SYgtP5LVspy157IZ8OtwkOVX7JclVdBb6w/XWeq85BGcv
	 x/3kjJAqz0FujsGs+TxDt20SDdSQeEvsj3BiyR/8QfTNHj6SsFvUHWhH37rWl+Jbr4MuW
	 8ZelS2zSP8lihM/bzbD6Hy/uwiFxjN1IpLLZ21YEOxx2kGA3Nka7tZZkfIqYt56oIWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293257;
	bh=4EhkhfEK4UTKIS2l6sBSoyhzIXuXXwMfLUr/YaJ5wEw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nO585V1Fqfo3CmBQ4zQ1/DY2TgwN0NPbz2LzZzBxO12lRqugzLLXlerkzJL568403
	 O1Y7e+APCczALB6MlDBQH0ERKOD4Ln/zWeSQveQP7rXvRbr8IknZA353SZuN2LpwJt
	 G2h22OC6V6nHV8IOLzwRuuVG3HrYFNKOegw9n3UalSMlNrldFGO0VMo89RKVHDTvol
	 lBt8Lxq1urkmkvKhLUf5sJ+XWh4cBFCXx6AX2kHzoAbX8YOgr1wsBYsGvbOt66LsZR
	 X0kBkqOIRr8V1baE7XCvnsLkQNQw6iT1Q5WAjKwkC0AjaNZ/TryahwpTPbyb1bIEhx
	 l8BPDKraMQ9/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29D5080998;
	Sat, 26 Dec 2026 13:54:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DA081A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:54:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F796400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:54:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GcDx0C3dRwkH for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:54:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5EA4540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eZ0q1hEy
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EA4540082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:54:14 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso1755682f8f.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 05:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798293253; x=1798898053; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5oEx4wI823HTFt3m0NCMPO9Sd/uVFTrcsTra9A4EPOY=;
 b=eZ0q1hEyjyYi2EDJcMcBgulAmMlIQzuWdY58K/Y5M58omZTL/A06U/E1DVkKID77kF
 2xMJvivI/SvJxO3rOcA4Blw6HFZY+5lS/dt6NwuMlxE61i52ry1zMLbvNlvdSRjJCs/8
 S7szSOWGnIvBuyUXrqGWIR3HIat7iNnbaSavvuCkoSupnJYv5hB28apu0d+k6t1sR8rm
 wx7WTTcpB9q4cmExlSMNNrA5axv+/w2rDBACL5OrUTty8svd/mSXFnI90VYLYgVWdzB6
 79aB5o/tsycXKoLGHSy4wZaKje9DiFcKPS7WieRmUStMRYfOMqsl9IiTFq2pubQj/UpO
 NX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293253; x=1798898053;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5oEx4wI823HTFt3m0NCMPO9Sd/uVFTrcsTra9A4EPOY=;
 b=EQr7V2ixkq3YX4kVZ+B0hQI09k2tDG4lMUzUgGBDbV48DUW1Nv6+LsM716UWaJNk7z
 ZSEuUiM2WGHuMBLItNObLCqDlBsvs665nNItOJgIwnyiBEkaPh7iz9RgS2lelEsELj7e
 8Wx1tZ18wM/juIQQI7tAbkIIkfsDUNAg9KIjNlTHHLGqAlhhLBvOydmjxMSjz+hw/llB
 vweLdaUzm1ddxLCwLLSgOVcn99+95IAFVf5fwm1wxnfcqbqZG8k2ADNvTBAo/OCCNFll
 A+6jtA25HKt/Q4iPesX+QDZugS+V56xoT+zdNQhZaZYYV4RGjMqgjlbh07TTgPih5Foo
 55nw==
X-Gm-Message-State: AB4q+uE0ZyqVlyY5kqvX7r0IizR7yMs+ismGJIobzVzCSib7uHswdrt1
 Mjacxc1V4oEFkDNZRTGE768GX5wogl3FyYJK4zSGCrvcYQ0C2bx1Eb8eI9XrdoO+
X-Gm-Gg: AZFdTZemS1bFzd5SgS0ZnhJvtx5X7n0ZNHw8lxA3C18PIDkfk1bais+OdgtVQVWeHFU
 RQI7P94SOSpt7e4ahAZxXPsIcE11Wx4UPod5mRIqV45RvwthifmHtzxRURV1aegP0fjJHoHPNPW
 zPHXXdNSwwGQNBhUJ5H4q5gy2PTk+wdTh1TPMxspOtQwtvJUh1pyYOG1HS2OxY1lo4F8xIZIYNo
 DAZ4XZJNXdZrXHnj4G/3KOVVlGI7GLhJ146dTjXaNsS0rxarJ2uj6Yh/nWM0ox4kW6CbHfRASgm
 I0OfVIBsSVCOu4oktwqmCJVJZTqdOqWi8a79RFa4ksXMoltn7yO9kh0h0wzWNot+/fMxFhbGWRr
 dJ7fHqy3KCy8FpYuQpDtnyKh6aWbzAFpduzeScLytb0f56iPZ+LQfJWejsXKX5Xwbhtw0AlC42l
 XdA8h9792ZWd7zGpgBfHrClwf1OJbh5O+Zglt4JBnXn0wotswfHMD06WFqrLYwKKDSfmWr5UQYy
 ljcqro9Acdh+b1nqEZjA+TZdWokF+HVJAZDyp8vSJ5mOqeOODsqfWhgJ3Jd/xLUu68/Cb4wKP9O
 sbsDtajcLRCC6Mu6vIIOfr0gqmWpzrrCvCeyDlhkQeaDb9JDlSv2PGXzYzV1CutnCM/xyLDb
X-Received: by 2002:a05:6000:1789:b0:4ef:a68a:49fb with SMTP id
 ffacd0b85a97d-4effe8b8cc1mr24423297f8f.36.1798293252932; 
 Sat, 26 Dec 2026 05:54:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm22397117f8f.11.2026.12.26.05.54.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:54:12 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 14:54:11 +0100
Message-ID: <20261226135411.3444002-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/optee-client: tidy up S30tee-supplicant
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

Align the start script with package/busybox/S01syslogd, the reference
in the manual:

- use the long form of the start-stop-daemon options
- read the arguments from /etc/default/tee-supplicant, if it exists
- drop the sleep in restart, stop already waits for the daemon to exit

Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/optee-client/S30tee-supplicant | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/package/optee-client/S30tee-supplicant b/package/optee-client/S30tee-supplicant
index 135476a10d..141f1b9c54 100644
--- a/package/optee-client/S30tee-supplicant
+++ b/package/optee-client/S30tee-supplicant
@@ -3,15 +3,19 @@
 DAEMON="tee-supplicant"
 PIDFILE="/var/run/$DAEMON.pid"
 
-DAEMON_ARGS="/dev/teepriv0"
+TEE_SUPPLICANT_ARGS="/dev/teepriv0"
+
+# shellcheck source=/dev/null
+[ -r "/etc/default/$DAEMON" ] && . "/etc/default/$DAEMON"
 
 # tee-supplicant does not create a pidfile, so run it in the foreground
 # and use "--make-pidfile" to instruct start-stop-daemon to create one.
 start() {
 	printf 'Starting %s: ' "$DAEMON"
 	# shellcheck disable=SC2086 # we need the word splitting
-	start-stop-daemon -S -q -b -m -p "$PIDFILE" -x "/usr/sbin/$DAEMON" \
-		-- $DAEMON_ARGS
+	start-stop-daemon --start --background --make-pidfile \
+		--pidfile "$PIDFILE" --exec "/usr/sbin/$DAEMON" \
+		-- $TEE_SUPPLICANT_ARGS
 	status=$?
 	if [ "$status" -eq 0 ]; then
 		echo "OK"
@@ -23,7 +27,7 @@ start() {
 
 stop() {
 	printf 'Stopping %s: ' "$DAEMON"
-	start-stop-daemon -K -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON"
+	start-stop-daemon --stop --pidfile "$PIDFILE" --exec "/usr/sbin/$DAEMON"
 	status=$?
 	if [ "$status" -eq 0 ]; then
 		echo "OK"
@@ -31,8 +35,8 @@ stop() {
 		echo "FAIL"
 		return "$status"
 	fi
-	while start-stop-daemon -K -t -q -p "$PIDFILE" \
-		-x "/usr/sbin/$DAEMON"; do
+	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \
+		--exec "/usr/sbin/$DAEMON"; do
 		sleep 0.1
 	done
 	rm -f "$PIDFILE"
@@ -41,7 +45,6 @@ stop() {
 
 restart() {
 	stop
-	sleep 1
 	start
 }
 
@@ -49,8 +52,7 @@ case "$1" in
 	start|stop|restart)
 		"$1";;
 	reload)
-		# Restart, since there is no true "reload" feature (does not
-		# reconfigure/restart on SIGHUP, just closes all open files).
+		# Restart, since there is no true "reload" feature.
 		restart;;
 	*)
 		echo "Usage: $0 {start|stop|restart|reload}"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
