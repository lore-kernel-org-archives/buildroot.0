Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC10C606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f7KLh5Ww;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMh4VYJq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAEB880C2D;
	Fri,  1 Jan 2027 17:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5vmr78mZZ7By; Fri,  1 Jan 2027 17:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B497980C5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826344;
	b=qLwUfPJtXjvCITTCI0nbEBkcYj6dUwgTuS6ucYusAUtNe5T5Ypub4pPSHbGySGMcY1rV
	 rKTQdHH0rSyiYCCwN9V1l8glcwAcaHSucemvpRSYQUh0PY22eJlycNnEujiqAR5X2aF+D
	 Q+B5HlvVBOK8bfa8PbzLaNrS2/MhpW251E6imRREtccgSVr5qPvGrHrKTRVN5H2YGqnJT
	 jyOl58qFfhyotlgroM/wRoEz5plK1IvZqjII9oH/qDRxaxfSqLpO4JrVXb6MCPtXdMd5y
	 NWODcrBB07VRoSLAVP9lwkPl0BqbMb/kemHnEFV3h/yhO+AJIFegxnUDCpclXye1T7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/WZxVG2MmOmVeEq2DcWMtyq7mlnbdNFYu8Z2c8Cya4s=;
	b=JjrVABw6tTDtt/VMYohE04ihZvUhIiLEoMCAxxjwvjhoCPshL5b3U9CPtc8Y3u3GEh9I
	 2D8Yrus6bxok7QDV4lmyrMckpyGpUGW3rChSknpdFDdVSULmKvk4HjjKDHn0JQGM9yXkX
	 DCRf58cWWArCU5OLkNYtX6CXtmTzjULU6b1PBG2dn6ERJ3SsEQJC+iqMzXY8D81ZRQy92
	 nIAA5rZxDEltJRiPkSiRzWW9xgilDQfiLCGSTAZtmCwWnYBA0cDEz0SHHQ+KgqtHAbUcO
	 GMkY+XbHlv6ma1lEcqokW+TmayouLk2K8KNHQAWX3weNap8FYxYSa3qu9toWVgaoUWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMh4VYJq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826344;
	bh=/WZxVG2MmOmVeEq2DcWMtyq7mlnbdNFYu8Z2c8Cya4s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=f7KLh5WwRPUad1Fep1LVLk4aI57umEoGBVkw+KCqDGdZZ1VoVsMJiToEk5cadXo7y
	 K8iRTS48+E6tqw4UH37+EB0eifeLSOYuppNd8S9d7KDWsaSzvIpGIXvN6+P258gHPp
	 rqxquSuO4Zt+wfKyC0J8W1n1iWsuwRGpYo6Ghhk83wAqPdb3UJTq5MwlS7UepFlSJu
	 JSGdfBv+kSvTUfEiteNRBwH/JsdGfdmEZz9kss/nfemH9YF1BOepaMUvsVTn8Dueok
	 dp0sCdV0p70UR8N8eDQo1AzE24QlpsT/a6V2ALrbTDBVv/nR7XbMEPTsnxGbKcLpyK
	 MJzNnNsOczkNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B497980C5C;
	Fri,  1 Jan 2027 17:59:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA002D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CADFD80C66
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8v817-0iPJX1 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4892F80C27
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XMh4VYJq
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4892F80C27
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:01 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso3809461f8f.3
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 09:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826340; x=1799431140; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v9si5sY+RzmBjkS4fxrpB8LcBex/Ze02OM2fR/pqwbc=;
 b=XMh4VYJqj9Zs30BhFqsrwSzVdDmA6ddPoYZZuSP/ABKygAM9pE/FYm4RO1qgqOUAez
 R8Q2ri/EfQHg0Qkz6km+izjfr88F7a19Zf/oCq6uH1L/s9wGWJQzXvB1ue8SDsjuLN1X
 c8dPO3vYydezljSW4k6L7eU+kKOAtLboiasTGGQAYCG2jWfOqJPx7MgqkMqrhDDl46Ev
 pYliGgadd2riN20YEQs/QHm7r/pf/ZySREzFTeJQmqgJa+LQtPvdY+TDcyqrk/GgoYIP
 yzmSYPIinf4Ypbdvo4UTGXcjobl/8e9r5uc7VP3gCGWRwjwZ9oZ4YOeoga8gSjoVNIbP
 qeAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826340; x=1799431140;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v9si5sY+RzmBjkS4fxrpB8LcBex/Ze02OM2fR/pqwbc=;
 b=hslDBiwEh5mSBME2omm4pZsbZVaexOm/ULEz5/2yTwTB4YwS7oV5aaGK42WiIIXdrD
 WcysZD5MH9DiWOx2cPFGuwRy2UWwP0tl5dO3j/lzZIJ9PeI/4A04c7wIjDgJEr3rO7Ej
 wHElVPZ+/21WoMWrUet3vQT7xSipb+hmPpCLgjIC6hEkM9PE05IMbSAGCT2LWka2mJbv
 huDkdUlerYvdTdlUAqKaI9w0fXCLK/UFKOAW8QEXutR6qaWnIXjm/gDR0FqAP326DLQO
 KUb6exL5kQNs84AjWhKuCjvt5bwUJJgvLOQKN/Fu08mM2HWOGnlZdN+Z9ShaqQUJg8qh
 414w==
X-Gm-Message-State: AB4q+uF0UwWaGXVSkuHgpKSgnN2q3AcYtNCkfnfzQtvN91tBvvIv7WNw
 sl0l3G1sowqPwUwzz+r9eFyGhK8ooocTyrSluCvyyZzhwBW6Lau6Pt9PCnYE5g==
X-Gm-Gg: AZFdTZek89l0T00rZi6njO4K5rSBcGTJS9jM197Lni1Jb0PPbBr/3J/6i2DRPVC/nUb
 zzz1K9+mUWu4w8KCcR8NgvtzzrZZ9c/+H6H46s2c40gblSB7zfGz8Op8QKWV8uViku/yoSr7Kqq
 rLLbvzR0cr4QSN/7R0aA6uuBHnPWNweb5Y+lQMqn1J7b9RDudYyUhSxVbNJcdlNU83/2CX95Hg6
 GHNyDYUnjeP2cd+zlVRu9AJ8HY0c3ZpTUDT9vt342CWwOyiUz3fozsFCtq0u6/hnFcKGQyEFt3c
 GbtPZeMOEgVZcRDn5w274D9LQUjx+ooyrwrIErqgXedTQJ2EsTFh+5AOET6QagH4NDk1dJzyZUR
 rjbBtoHfLSyTlcYNgzA+bCQE9sQrs7KqDO3gmW1aoYdsKxtuXFopiyYEdwUD4uSJT+htTTXR4jN
 bhD9aDC8G8MRPAmL+y+fmtz2p2EJbAHfSGQtnNfEv4vSwdgFd0Ym6HkkVCMQGkUqyWWX/n806uD
 DKnH7HVi9tC/r4514Ik9L10Lf4LTokCaT1YLjyoY7UIzIjmwULLm9N4u0fBYudidD2TFOhtLnX3
 IKO259eOLJvtJ4aEnXQuQACzmbUaJhbkqYn2d+Qk9VZaWOc5Ds0wtE/w8DMbZiaLRFfGOf2K
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id
 ffacd0b85a97d-4f016544d5fmr54755289f8f.50.1798826339981; 
 Fri, 01 Jan 2027 09:58:59 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm60557272f8f.45.2027.01.01.09.58.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:58:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 18:58:46 +0100
Message-ID: <20270101175848.3860286-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
References: <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 5/6] package/python-web2py: rework the init
 script
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rework S51web2py on the model of the other init scripts:

- set DAEMON and PIDFILE, and read /etc/default/web2py, which can
  change WEB2PY_ARGS;
- web2py.py is a python script, so the process is python. Start it as
  "/usr/bin/python3 web2py.py", and give the same --exec on stop, so
  that start-stop-daemon finds the process, and a second start no
  longer starts a second server;
- wait up to 10 seconds for the process to exit on stop. If it does not
  exit, stop fails and keeps the PID file, so that start still finds
  the running server;
- fix the shellcheck warnings, and remove the file from
  .checkpackageignore.

Also use --no_gui instead of --nogui, which web2py 3.4.8 deprecates, in
the init script and in the systemd unit.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - stop waits at most 10 seconds for the process to exit, and prints
    OK only once it has exited [Giulio Benetti]
  - restart still calls start when stop fails, so that it also works
    when web2py is not running. If web2py does not exit, start finds it
    and fails

Changes v2 -> v3:
  - new patch

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261119095629.1990220-5-angelo.compagnucci@gmail.com/

 .checkpackageignore                  |  1 -
 package/python-web2py/S51web2py      | 80 +++++++++++++++++++++-------
 package/python-web2py/web2py.service |  2 +-
 3 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index a3db16690f..069a99ba10 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -708,7 +708,6 @@ package/python-pyzmq/0001-detect.py-fix-the-ZMQ-version-check-to-the-ZMQ-versi.p
 package/python-scipy/0001-build-sh4-FE.patch lib_patch.Upstream
 package/python-setuptools/0001-add-executable.patch lib_patch.Upstream
 package/python-sip/0001-remove-join-from-sip-h-files-string.patch lib_patch.Upstream
-package/python-web2py/S51web2py Shellcheck lib_sysv.Variables
 package/qextserialport/0001-Create-a-main-include-file-QExtSerialPort.patch lib_patch.Upstream
 package/qextserialport/0002-Tell-qmake-to-add-a-pkgconfig-file-to-ease-usage-wit.patch lib_patch.Upstream
 package/qt5/qt5base/0001-qtbase-Fix-build-error-when-using-EGL.patch lib_patch.Upstream
diff --git a/package/python-web2py/S51web2py b/package/python-web2py/S51web2py
index 11fe912afb..1d21fe83b1 100644
--- a/package/python-web2py/S51web2py
+++ b/package/python-web2py/S51web2py
@@ -1,25 +1,65 @@
 #!/bin/sh
 
-case "$1" in
-	start)
-		printf "Starting web2py: "
-		start-stop-daemon -S -q -m -p /run/web2py.pid \
-			-c www-data \
-			-b -x /var/www/web2py/web2py.py \
-			-- --nogui -a '<recycle>' -i 0.0.0.0 -p 8000
-		[ $? = 0 ] && echo "OK" || echo "FAIL"
-		;;
-	stop)
-		printf "Stopping web2py: "
-		start-stop-daemon -K -q -p /run/web2py.pid
-		[ $? = 0 ] && echo "OK" || echo "FAIL"
-		;;
-	restart)
-		"$0" stop
+DAEMON="web2py"
+PIDFILE="/var/run/$DAEMON.pid"
+
+# "<recycle>" keeps the admin password set at build time.
+WEB2PY_ARGS="--no_gui -a <recycle> -i 0.0.0.0 -p 8000"
+
+# shellcheck source=/dev/null
+[ -r "/etc/default/$DAEMON" ] && . "/etc/default/$DAEMON"
+
+# web2py.py is a python script, so the process to look for is python.
+start() {
+	printf 'Starting %s: ' "$DAEMON"
+	# shellcheck disable=SC2086 # we need the word splitting
+	start-stop-daemon --start --background --make-pidfile \
+		--pidfile "$PIDFILE" --chuid www-data \
+		--exec /usr/bin/python3 -- /var/www/web2py/web2py.py $WEB2PY_ARGS
+	status=$?
+	if [ "$status" -eq 0 ]; then
+		echo "OK"
+	else
+		echo "FAIL"
+	fi
+	return "$status"
+}
+
+stop() {
+	printf 'Stopping %s: ' "$DAEMON"
+	start-stop-daemon --stop --pidfile "$PIDFILE" --exec /usr/bin/python3
+	status=$?
+	if [ "$status" -ne 0 ]; then
+		echo "FAIL"
+		return "$status"
+	fi
+	# Wait up to 10 seconds for the process to exit.
+	tries=10
+	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \
+		--exec /usr/bin/python3; do
+		if [ "$tries" -eq 0 ]; then
+			echo "FAIL"
+			return 1
+		fi
 		sleep 1
-		"$0" start
-		;;
+		tries=$((tries - 1))
+	done
+	rm -f "$PIDFILE"
+	echo "OK"
+}
+
+restart() {
+	stop
+	start
+}
+
+case "$1" in
+	start|stop|restart)
+		"$1";;
+	reload)
+		# Restart, since there is no true "reload" feature.
+		restart;;
 	*)
-		echo "Usage: $0 {start|stop|restart}"
-		;;
+		echo "Usage: $0 {start|stop|restart|reload}"
+		exit 1
 esac
diff --git a/package/python-web2py/web2py.service b/package/python-web2py/web2py.service
index 0274bd8c53..dcf083d3ea 100644
--- a/package/python-web2py/web2py.service
+++ b/package/python-web2py/web2py.service
@@ -4,7 +4,7 @@ After=network.target
 
 [Service]
 Type=simple
-ExecStart=/var/www/web2py/web2py.py --nogui -a '<recycle>' -i 0.0.0.0 -p 8000
+ExecStart=/var/www/web2py/web2py.py --no_gui -a '<recycle>' -i 0.0.0.0 -p 8000
 User=www-data
 
 [Install]
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
