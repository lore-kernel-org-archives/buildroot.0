Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F267606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G9YaH/5z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RGvD5Uxk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4AE4360762;
	Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1dkI3kTnUll5; Fri, 25 Dec 2026 10:21:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1FADA6064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194079;
	b=a+gPJ6n1/E8Dn/zBBnExqkZpzcKx4MzbM+4Rb107T/ZlMHUM2EXCrs17F4P70+qik0iS
	 bdDpV3RWnV3xaECx8Kr/41AhUnbLTYyXXnmL2IHOiCtXNQ/Sp2i3msWvenAI6rbrt2icX
	 j/+17feSyVyzfjy4bqiKumjYM7+KaIqdEcVVTihlo/ZxUJcplxgomAI1aQgCeLPT98SO8
	 HTqci90/ObihbEr0a5+wfWf8JnKODzLafCMDzKFwXlFe7jJHFmKswQVV+oNcsu/HRq1A1
	 nw8t6GzTfFHsTcjVuI9fvQt1KT5+hMv0k9MtfVtYgbgCYkhIe9sWZhadZB6xshSxYvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9532yURmf2EYDEMW8F22vUPYsG7Mk/+eyIalLsYiOBQ=;
	b=iI0VUesVIQ2mGu1Go7vjYFtcQBUgb3OQzNyfM3uw4cG1H+lwm+lY2meDshD77iuy/kea
	 nPYKvMMltzebzI4cQ9iGwbY3BjUyj7Ov3QS4ow8dYWZa9Nbggz7FtV6cLVKPXKrnUnkMx
	 m7GExNAn1cOveCU1oYBhrby2g3vmJco2fj3N4aNsnJx6K4p+U9r9pffoX1W6WPNu8jL/z
	 uZNQb3ujRvbS8Jxx0hZ/QiW7EVc5q5F5jKWo8sHFh3w+EO5X2Wgl+rLze20PnvKU1vfiW
	 92f2k83fVDBVEvjfm22I5gKj6Ij4TywpZ+liu9l6OiwWvTL8jLYNierRa4KKaJF2j+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194079;
	bh=9532yURmf2EYDEMW8F22vUPYsG7Mk/+eyIalLsYiOBQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G9YaH/5zDr9jDYmK6WQCBBPZFoFg9lGzDjXnJsBt6hs0egMYgBWoRnDdPbjJExXtM
	 Rh/sY7+kCxssP82N4VPikwoJrnCIT83s5yuSIjwjitZ0tECcIxBPDLSH6mOs4o4fls
	 S1J7BtGN4Yw09W96UET70blr6An8xkWOmrWUstvk/cLSsggoeQWiDU8HcgdG7Q2xHa
	 LsSNQXWXhhz/AdNNXhS715GxxbIlMzVg6TZsfz0k53JXobJx5cxeXheqpmyFRr3kiT
	 lSb44xjIWEV4Gs80o5nuoGyY2PbJSu6J0SNw6XBXXr4+F4uEvCqgsnIM82MHjYqjDZ
	 Z8zBLJlmOG7yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FADA6064E;
	Fri, 25 Dec 2026 10:21:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6354E345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 48EF740743
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0lRKAxN_vlDo for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 13BFD406CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=RGvD5Uxk
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13BFD406CE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QAxvmm7ct6mh2QAxEiYU; Fri, 25 Dec 2026 11:21:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194070; bh=0STE6md27fQtrnZOpRs2ktWuXQ3FUNq/xra5cms0HAE=;
 h=From:To:Subject:Date:MIME-Version;
 b=RGvD5UxktqWtMW4dlnCfAjePvxK9oGo1gofIXY8Dqt9Lif6ND/uboP/jJOp4dnrXW
 /VrvW4jg+Q382x3ip1iYtt1jRhcgx6CmZtSWqDi87SaHYKhD4kmy8EEWnoOc6BQnhQ
 9CC7ODbInqDtQYQ+L6sYksXeSs9VtumenK09ERbuQLwI0sPrO85apqg5rn4ZHueass
 A1TpcXIILjVfoKNVK7MJXfyjebqZNMNC55sVrcXqV4aTFvHX/XK7jvlVSW+A/x0olY
 90P1/MNePmzQLYJTKdyIMUNsKOafgVwVGGXqTM/fmmChphzscGAkHHBAOVZmE+a6p3
 pv5oIoOompmuA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Fri, 25 Dec 2026 11:20:36 +0100
Message-ID: <20261225102048.829656-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIQ6aAdEW+NtZswSmCpmvR+hZaXwRkV6gxTxFbMgbJoCbFayVdJGNNd862zziSNuhsKHsEJsd1+plksAvgCnNwiJ2O8QBNn2kcB8cdP/vOPGKp2AVSqK
 3aIas568oPTwkAufZpZYxxWToO1gOXDqIXjEDKqEW0SmDEfzV6+yy5oP7b8//xKLZpKbOfsjFVoOiskzrzhcKbApGFh+y0RZoqnhbyvoTr0+DdkjT/S5ysjj
 cWahx3PYJ5ieONCUTZZJgpE/IzWczEKY1H2VbMLAL3I=
Subject: [Buildroot] [PATCH 02/10] package/rtmpdump: fetch from the GitHub
 mirror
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FFmpeg server advertises several refs with an all-zero object ID. A
fresh git fetch fails with "not our ref" before it can check out the
requested revision.

Use the mirror at the same commit. The generated archive is
byte-for-byte identical to the one on sources.buildroot.net.

Fixes:
https://autobuild.buildroot.org/results/842758071ee4297e855566c1eb9330766bd0d0fa

Fixes: 6626bf7c5fc1 ("package: replace git:// URLs with https:// URLs where possible")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtmpdump/rtmpdump.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/rtmpdump/rtmpdump.mk b/package/rtmpdump/rtmpdump.mk
index 4dfacb594a..074504bbd9 100644
--- a/package/rtmpdump/rtmpdump.mk
+++ b/package/rtmpdump/rtmpdump.mk
@@ -5,7 +5,8 @@
 ################################################################################
 
 RTMPDUMP_VERSION = 6f6bb1353fc84f4cc37138baa99f586750028a01
-RTMPDUMP_SITE = https://git.ffmpeg.org/rtmpdump
+# The FFmpeg repository advertises null object IDs for several refs.
+RTMPDUMP_SITE = https://github.com/mirror/rtmpdump.git
 RTMPDUMP_SITE_METHOD = git
 RTMPDUMP_INSTALL_STAGING = YES
 # Note that rtmpdump is GPL-2.0 but librtmp has its own license and since we only
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
