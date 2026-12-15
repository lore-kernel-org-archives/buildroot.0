Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE01606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 16:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kgsO71GM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AK5S3aQo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4185A4043F;
	Tue, 15 Dec 2026 16:28:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id apuxAsD7g3e8; Tue, 15 Dec 2026 16:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 404E640450
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352115;
	b=fSYdo72SPAnQ4xDy/CHbPiGGC2/JXd+JvJ4OCaiBKHsBo60w9JSiP4X6WsD9AJdloD5Q
	 vDDB9qNK23lHOdX9VXy3LXBVNLTb/OjVdj4CdwmcwgHV2tCKiBYTYOJLpW187Ee8oCltD
	 wk1HjskKgagBVm6VBcdl6clvYMTbxscusROei5aG8W4C3A0+iL4NbgiYzxRbhVKjHn1c4
	 NtZjRp69ZARnmdv7gAua+aZA5xmdmSUfqT8KerV3XmKFHacyu4+hSLhg3NQbSKsXT7xRV
	 7r/syJgKMu2NTngg6QJ2e34Y/7lT29ZAAKO17M+ZjoHXoKh4RnJ67FbI5oCK6CJozkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CAHjAnuz/veH0av/8Zfz06VkJXJg7iWVGd8qxUtGOkM=;
	b=H/oAacv+xqsPT6JT5g9Qn+ZynA/kqWhEq4HrcgmoZtZYE6pYPqwUI0ik85zMgivqEWlq
	 zwY6HgFcc9IdzFzDKcS9UPY+pcMC8/KgyZ9j0uG7uFN2E6RhitLELSE5HDP0u3F4nSLRk
	 B55VevuT5t+Mgf2VkZKbu0NFG8ADa1VR7vt5Mq/CZQB+7p+hOkOrRj1/IRdF19pU5+At4
	 Wmiy79rrH0+YhpV2oBWu89nEanXvYp6paFFpxfDDIfpqGu5Fb+UNIjRm9XcenF76bXqM1
	 f3Fw+c6aGAJvE8X2Wztmce3ygYrlnzzqM4krmllBXYGHLRaAf97mFnqSnuMa7sNspMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797352115;
	bh=CAHjAnuz/veH0av/8Zfz06VkJXJg7iWVGd8qxUtGOkM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kgsO71GMY7L4ts9gCeHlezm0TvW4526J+N4mZGGAWxUEReNcc8Q1tQzsvwNAyLvpb
	 nTLXpLe0vlWcGHVQ/u2vDompAfsJqDR8O7+s258zW6bdOJ/nIaV2SYA6kdeBUPNasm
	 15daFakTMyh9xveSvFe02wzbOuVeh6ZU5RtFkgpp78tfmVgy3t7xplUwvoRc5KP/wH
	 3s+UvV8O6+iBhacnRYR6YH5b23LLAc2ceUoBmhyE13XQTu+hTwhto0JdrcFB27pOTp
	 sDNhZPrjMvcPGhPmW4M40SM0beeW79DkbZj6q+0ocWCdW6RLO9fExYThTgj/SxUnHo
	 Hj35OPdx6SCyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 404E640450;
	Tue, 15 Dec 2026 16:28:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27C8E364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 16:28:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D55F40128
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 16:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zsKcHRMv8Kgp for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 16:28:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 046B64005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=AK5S3aQo
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 046B64005B
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 16:28:32 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so613946f8f.3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 08:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352111; x=1797956911; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JJ/Q7UU5puvCIlLwIynQRuVTNRoWYTTJCaEWFBRVaIU=;
 b=AK5S3aQoYowRHrTPdhiqcWY2m7YYflba6yzlbam21/+Edw7LKzaVqG1muhZ1ToPqaI
 7tvPa5rr5Nz/BcYGSWUTaIU0ivddsWnxe1a5OCLDOgJy3VnpD8ifuJ5/pRbBFGUIDiR9
 CsMgg/aDZyqCAtw6l7xyByqXMZUnuK1qD9E7AEYalsZXiD7KFqERz16vwEjAXKmrhKM5
 u42KjREkve9pUalYlKeDuepW053GkWkzRYBl7eF9RfJAsHfoN6/Jmm17pUnw0FxpsmQ3
 INBSWhPxBcPMqOCdOPDpN9IattAqgY8QhbucwbYwcjCHYnm0n8Dv5enXSTrTjOUCTz0/
 hnoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352111; x=1797956911;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JJ/Q7UU5puvCIlLwIynQRuVTNRoWYTTJCaEWFBRVaIU=;
 b=S7QV9PJOnmc4H2R3mdr7HHOOoo9BhZNDchGtCvvqYTvlQ4A3xhVltHHa1lCY7fiTHc
 dceJ7qlCAW+l3KzmGySkkGeBBLkvOAMzcP+B5cvuZzAiIGqsUWoLHR/cXL+uw+W9Zuji
 scJlV/roILnNGCGU8o4LfNLg8MrArUhQqBgcTngTIo6dH/5Pvdo7eOUyylOmgMSmCQs9
 BRgLF9LSPPak+hNKY0lFWhDYiGbvPzPkPvxNh2nhF/mbNqaqyh91CYSfT+s/LnWva4pY
 7Uvn/3GW38FDRMtp7KhafKNNKCtM2ijFNTwqFVgwUtY0kMwsx148N0+ECsGl0sz0b7sj
 rSGA==
X-Gm-Message-State: AB4q+uHe/vveGm5uyLutJbVrbh5E+x5zwHbqiw6I+fq9Y9SqmX4yAiWL
 8tstJ+jgK8/ZqfBdNbRGtwy1P9avglU2maykZ76siWybut90jmzY1ctJHkySTw==
X-Gm-Gg: AZFdTZeLKEUMKvkoexDD5hDIKTOVV6lhZlcpCRu3jgRA92dymjeB+nX+V21Ac8kZ6sL
 KJCC0iZ4U1de2vB95+HLyvm+X3o0zjZgXqmu0wolDOhyt401iqUrzn0daiZxV1rHbMAehBUs0if
 f9f9aUeoe2VF2W/far4OgmCsfeayaoK1vTu5YVledu0WVf1jQR6iKFigxdXSPxLBG/94UbLFdMJ
 x94orizPj0Cq6NTfNM+m2lVQ9/CsrmHCfEwMSPxgBW7wSMKxQxsfCmbz3WxBof5AW6Wa3/X29GP
 rir8CAfQNBQdJRmR09/qpw44d658RGkigyLmMEUNnnIirmZF8QXk1YCahEa3sqcVmXOu5qry/Vi
 MewLSclw7L+PMoVosV7bzKTTBr0mw544Ewp89e35SeQRjsd9ssHG/Q6TnSlYUF5e52GS8LqKIsg
 OWWOUlkHbyOmyM7oR9WjvOxLFOrZExJSQoI8G0Poxpi37zBk9W4S2MeCM0y71liXEC5HwJ+2lvg
 JFLcQGuzJkMUlUkTK4Qyhinwc6ZFqgJJaYYS/n2kJj8JOHjVWOzW0ikRiLZ3MERDPyaApTy1GCv
 9JKmZexoXVbJN/RDYS/szy+gtgPSxQTXUFtd+0vV1J6rYowFT4FWHldSMnkOgGHE6oZ2fxbEUe4
 =
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8f9a:9654 with SMTP id
 5b1f17b1804b1-4bd8f9a9750mr35961865e9.5.1797352110695; 
 Tue, 15 Dec 2026 08:28:30 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8911sm56153555e9.4.2026.12.15.08.28.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:28:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Fiona Klute <fiona.klute@gmx.de>
Date: Tue, 15 Dec 2026 17:28:28 +0100
Message-ID: <20261215162828.2411511-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
References: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/optee-client: fix the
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
file. On stop, wait for the daemon to exit before removing the PID
file, like S01syslogd, so that restart does not start a new instance
while the old one is still running.

-d also made start wait until the TEE device was open. This is not
needed: the kernel holds the requests of user space clients until
tee-supplicant runs.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- stop: restore the wait loop, start-stop-daemon -K returns as soon
  as the signal is sent (Fiona)

Changes v1 -> v2:
- stop: drop the wait loop, remove the PID file like the other
  scripts do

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
