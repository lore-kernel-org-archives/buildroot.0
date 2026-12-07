Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F916606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 21:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GcuaqLMP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6F0C60609;
	Mon,  7 Dec 2026 21:32:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q1bkiief06Cb; Mon,  7 Dec 2026 21:32:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1E56605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796679128;
	b=UglbxcVk9wiVaDXll9q8we504BP4g7/PsLLHBtTkQsBTcI4P5JDI/E00B7eHMGD3chw7
	 kPQbCLYk6rHesJIhFTYPryLVnwGhmQj7ajggx7t3lXo1k1Jsxw4s3nay6L7ul7usZdVNf
	 Rdp7ts0wpGb9Q6RrzV5n5bs/fY4DCAq7G+Rwu47Bp5UhSyKtPEnDcv83A7cFxnTddgSno
	 XpL1Akymq3GZelqIQ3q6jiRvPLJA7YlLQtZAYV1PwMGMBu9ZO11t3HWYGhRIWSNvRqn1+
	 cK2OGGbJHGt7i/OnBvg8lJr48fh/7vTmkry/iXdUlA4K6TYl+VkQ64gJbDK1xPGFRHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796679128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OVyQr/VaX1IRjOurKhVLQhNhnxY3HP59lHC7SB0JT/Y=;
	b=UG3BviGdXj8jQqasWz7eZcJ/YcJGSw12jt6Sf/VxrCbzgu+kBOlIdttD/zdBMOD9wJ46
	 WGpQzPK9F6LM1T3UeWNTlzL4DH7rx9bLSba5+UfoJO89dX/W2/+uma8iKDQ6dJEx489cg
	 m/58VFd+pnoDfVGJ33UsKdH5A/wYAWw0IVKRqZYDOp0dAjR4ARpSEAv/voTxzYzz/RZHL
	 DeEA0AA05rJrcZDiuUW8GyCa+6JXuO8HGxwX7JKgVjgWiK1+C+iY0IrOXSeKxX3tCsyKe
	 151uE74bhMITTFsnUD1FR1mABXAbz6JfOZL2UkRNor9B5Oi1//ygTi0q5YzZzMfiIYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796679128;
	bh=OVyQr/VaX1IRjOurKhVLQhNhnxY3HP59lHC7SB0JT/Y=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=GcuaqLMPfH4LYF0NqpLuk7o7j9JI5ZfSKB21eYbbXSSk0pycobr7vLQXIu/s8//dP
	 2BaOKCRS28R+xSdpJ5Gy41XL2LQlOZpYVfIiqc2RUpPMVeNbgzBkHySC+w78DwzT3l
	 81n0u7rg3AjeAtY6mXAhuL5p6zLWemvZV5oM4S6fFYRjt+EC6qO0YUuIp5n/Ap3Qtp
	 AlvqKCmXNX6d1Vju18po8PdLyzYxKFOwOTb+nqfeXVzxrtAsPfk9yQChKpmY80Wywy
	 0jLdpNWqUbWA4HDzvKoLb8JdJu7zUNP8+sMXGH0Q8t7jUlt02f5jXmEH4Oyeryf2cS
	 oRkF2hXBtfXKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1E56605FD;
	Mon,  7 Dec 2026 21:32:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DCC3425C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:32:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C27204058B
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:32:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Dx_7VjgLWd6 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 21:32:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7277140580
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7277140580
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 21:32:02 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796679120; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:B8b24xi9NZQ/DGPyCN7SmryzyApZ
 aU5jZVrqmfHc1SmdKU3UoZbRHH5VkZP28p1nG5XDMgudDD+M1H9wF0a7Fcncn05JY0PNzvd8MxO
 FzNAvdjPUVzabQ2qbnngzZSehPC+M18Q6mwvMwXVVVinxtXWWkGawLYyWpyyP2YsOyAIoTmRnb/
 wcPyZVfTjKkkSPpSaZrvRgBxPlwcNU4C6iSQRRQSz0xpO7PebDIFxfHNz8tsY10zawMoDwkM4lw
 4+NKvbttC8h8jBIeuaoAjYPCR3Dj4eR8k3gqUnf1itttLnWYktfFwnG8FJsWABtcQfgT/qw3Jl3
 mBzHfvNfdD035Q==;
Message-Instance: m=1; h=sha256: M6g+YbphKa7fjKm2KLa7YHzXdUKXVMKLL6/hzVEXXFY=:
 Ogl3uFazDF79U6s1JYM+/IvZ6f1iQ6g/Z225wahv1zc=, sha512:
 Xf6RgDN871fWGWWR4ID74kIAWiHSuXqPDbprkn66c3sD3QveQfY0Sv3e1gJ9ujec4Q+pUBnEFzm1NROzalwwdQ==:
 b41uTlrRloftc/Ex2dfukp24WkHtD0SHUXBPaPMd0nZ9Zju4RwQHO8NvsqaGFxxX+PyH7LkYb3ohhxHSjHolcw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MnakX-1yHOvb3of7-00q5S9; Mon, 07
 Dec 2026 22:31:59 +0100
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 22:31:42 +0100
Message-ID: <20261207213142.355170-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:dwcwEsskIg9Q47CKCTUXNSxyxAk+dEK4RIeEFtkw8H/hBkGdEYz
 pIDtkI5aYXoHlrSrUwZqD61Mbv1uOxl0CF6q/k41CkROVOg5PXVJTmTYP7TvC8AdbkIi57D
 3qrZzt8O4bqIsxXR+uXabDtPfBG+PBFb6UoVS/Vs1/sKetcgkVLSXMKr1vn5rwUm+jjqUzh
 pmaiNcVG7/L3CJs5Y0hJw==
UI-OutboundReport: notjunk:1;M01:P0:rO8+MqGiHuY=;gv3pbnONg8/BkK66byL68+slU3i
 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
Subject: [Buildroot] [PATCH 1/1] package/eudev: bump version to 3.3.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Bernd Kuhls <bernd@kuhls.net>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog summary [1]:
* add --pidfile/-P option
* correct an entry of the software radio hwdb

Use the new --pidfile option and --daemon to start udevd from the init
script. Udevd forks after opening the control socket, so we don't need
to probe it any more as was the case with "start-stop-daemon
--background --make-pidfile".

[1] https://github.com/eudev-project/eudev/blob/v3.3.2/NEWS.md

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
That was a very short time from me opening a PR to add --pidfile and
upstream release with it, so this supersedes my previous patch to
patch it in on top of 3.3.1. :-)

 package/eudev/S10udevd   | 18 ++++--------------
 package/eudev/eudev.hash |  3 ++-
 package/eudev/eudev.mk   |  2 +-
 3 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/package/eudev/S10udevd b/package/eudev/S10udevd
index 4dc5eb3566..a392b4cc9c 100644
--- a/package/eudev/S10udevd
+++ b/package/eudev/S10udevd
@@ -20,7 +20,7 @@ DAEMON="udevd"
 PIDFILE="/var/run/$DAEMON.pid"
 
 SETTLE_TIMEOUT=30
-UDEVD_ARGS=""
+UDEVD_ARGS="--daemon --pidfile $PIDFILE"
 
 # shellcheck source=/dev/null
 [ -r "/etc/default/$DAEMON" ] && . "/etc/default/$DAEMON"
@@ -29,8 +29,7 @@ start() {
 	printf "Starting %s: " "$DAEMON"
 	[ -e /proc/sys/kernel/hotplug ] && printf '\000\000\000\000' > /proc/sys/kernel/hotplug
 	# shellcheck disable=SC2086 # we need the word splitting
-	start-stop-daemon --start --background --make-pidfile \
-		--pidfile "$PIDFILE" --exec "/sbin/$DAEMON" \
+	start-stop-daemon --start --pidfile "$PIDFILE" --exec "/sbin/$DAEMON" \
 		-- $UDEVD_ARGS
 	status=$?
 	if [ "$status" -eq 0 ]; then
@@ -39,14 +38,6 @@ start() {
 		echo "FAIL"
 		return "$status"
 	fi
-	# start-stop-daemon returns before udevd listens to kernel events.
-	# Wait for it, or the events triggered below may get lost.
-	i=0
-	while ! udevadm control --ping 2>/dev/null; do
-		i=$((i + 1))
-		[ "$i" -lt 50 ] || break
-		sleep 0.1
-	done
 	udevadm trigger --type=subsystems --action=add
 	udevadm trigger --type=devices --action=add
 	udevadm settle --timeout=$SETTLE_TIMEOUT || echo "udevadm settle failed"
@@ -63,11 +54,10 @@ stop() {
 		echo "FAIL"
 		return "$status"
 	fi
-	while start-stop-daemon --stop --test --quiet --pidfile "$PIDFILE" \
-		--exec "/sbin/$DAEMON"; do
+	# udevd deletes its PID file on exit, wait for it to be gone
+	while [ -f "$PIDFILE" ]; do
 		sleep 0.1
 	done
-	rm -f "$PIDFILE"
 	return "$status"
 }
 
diff --git a/package/eudev/eudev.hash b/package/eudev/eudev.hash
index 01118be832..54dac57483 100644
--- a/package/eudev/eudev.hash
+++ b/package/eudev/eudev.hash
@@ -1,3 +1,4 @@
+# from https://github.com/eudev-project/eudev/releases/tag/v3.3.2
+sha256  ccd413076d331ca0e59a33e6f0e1613fba117af7d8a27d34530e88825ba24579  eudev-3.3.2.tar.gz
 # Locally calculated
-sha256  4d43e291ae0bd4dae220742425f05726a374f4db105875160ae07fc8784d61c9  eudev-3.3.1.tar.gz
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
diff --git a/package/eudev/eudev.mk b/package/eudev/eudev.mk
index 93beaa905d..d44829da3b 100644
--- a/package/eudev/eudev.mk
+++ b/package/eudev/eudev.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-EUDEV_VERSION = 3.3.1
+EUDEV_VERSION = 3.3.2
 EUDEV_SITE = https://github.com/eudev-project/eudev/releases/download/v$(EUDEV_VERSION)
 EUDEV_LICENSE = GPL-2.0+ (programs), LGPL-2.1+ (libraries)
 EUDEV_LICENSE_FILES = COPYING
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
