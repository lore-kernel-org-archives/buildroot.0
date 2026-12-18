Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31413606A32F
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BycVZk6Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KMPmrNWs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B33D61035;
	Fri, 18 Dec 2026 20:48:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VMg5R5u-S9TD; Fri, 18 Dec 2026 20:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5DF236100F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797626914;
	b=UuguSDsW6r9EshXWKcaTJr5/lpVIf6/S7ObOL/UC6ail6qsbHoJSeBgNX+KDa6BecVLT
	 qeRZDbMaTH26ezg5UZ4yhMJGyWqPhRtJooI3Gkj7tw/l2MtXd9LKnX81fgnxOpynhUYwo
	 qf1Z6ulM9IFrC7wmhTck8EC7B9kMYQOvCkq0RWjtOmYFHObe1HgqdvPTkVCtE6VjlNMro
	 qxCM9BhvSWAOCFlOby1dnPfJgZqEEk6pTkqpRrKw9/D38cMMr63iPjTR8/DzW9A+LX+9l
	 LQPWnbJn7jPsZPKxC6g0NIomNl00kWSxwgVnbPX2E04ITyaA8QGt0Fw1M1TYXTWPiqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797626914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uTdKaGw1p5gPecmKJBn8oKuLcLcyx3ejkC40J6bDUfY=;
	b=r7BX4neuIW15+2wiyvCwJ40bCkGE401tV25OuGT4oVk0cRStgR2yXNbWsK0qRmyT+Cfy
	 vFF8lAyXuiohHT1GM4UIBZzu0c8yzK8NeJE99TZQL1RAIwRZhLFKrcCH6TFgHiBrYagS9
	 I5NGxetqz/mksIPwpLEkjpK+UMONOxdWy/3hHaPQN0nrDwTxAarz5Fl7vT36BuyC1fCIn
	 p5WyEnltryXmMNMXH9CVib+lWZGXY+P0ox9ZZZ6eWIwveiGARjwCcVHJFVFZdWzKpGchW
	 TVi/vY1nJOHuPsk+fsodhIgVsF8ad3psPL59O6D/oVAxKrdf0QWAxPhkdV0J2seAVkQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797626914;
	bh=uTdKaGw1p5gPecmKJBn8oKuLcLcyx3ejkC40J6bDUfY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BycVZk6QvGkPud7A+oAVF7YkV4WJtAJt7/5asAecBv/Suk3lH78Z9kJC8jwa4w0wB
	 3+1zwKzw5E3GdQTeyctUWwDUCuLTCrRmzE8cOGoYyQqDU9KGBzlSLUiNPanXIOc+Xq
	 zGXAnJGHSxqZbjBRDo4+tShhWFPTR2eS+3oDWwFw9uvO3qDBqOq4IkXDv+x6a3C+58
	 MUKu8QfBUaDXfo7rg+2HIC0QhO9wz5ilUTu0XNAJ60X920utPzAmUAQt3Bv+fP4hgR
	 Wpg8xGV+7VMF7YG2TZP6nLtFK8t4Z6k7UM603tGQeMcWHn2NhzEwK9+ednLSbqtsuK
	 japqswnKz9rLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DF236100F;
	Fri, 18 Dec 2026 20:48:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BB95A311
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A232240B68
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2qrTQqH_xnTp for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:48:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5913640B4C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.177;
 helo=smtpcmd15177.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KMPmrNWs
Received: from smtpcmd15177.aruba.it (smtpcmd15177.aruba.it [62.149.156.177])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5913640B4C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:48:27 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id eesKxje3r75O9eesLxeKNt; Fri, 18 Dec 2026 21:48:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797626905; bh=1r8wyyBWOH3yG0ZMlCCRyJwu44GMW3NsXbuaQY6bvKo=;
 h=From:To:Subject:Date:MIME-Version;
 b=KMPmrNWstcv4BCVIQ7JM07kubI+m3FCt+KvYlE4RPDdgq1KH/hq2m05NQAALhHCWK
 pg/5ofOupGDjtYvgaVJcCtyk7lO3+Gm5xQ7f6YISXTQhe8dIMngw87yFxHqbJq0ttl
 vQ5mY2Ald+Ac2onRnv5ljBulhgRcQqQag9q2HtFHxEzbxBu88OO0OfRZhsQEhLLJwE
 VJX36zJ8crTUSTXDDg+2UTxaO9t/j+Rlri+XSU5NqIs9FaOc4xs64ODudwGuoTG37r
 awvva4RWL+7ch2mzMR2Bfyi4Zn63RFJS0C+oL9tKlGg1b3kliqdoM7bBJlL86NLtEq
 RTBLrgxxQ0M9g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 18 Dec 2026 21:48:23 +0100
Message-ID: <20261218204824.1256579-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
References: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAoyES5p1i98t84DdkODRQWVRABlxRgRoGXilc72MU0p8DDTUbVImFAwwXkjaXZW3QBl4IDUqPVwn1jv/UrcR3KQRaIiU9F65jtGJvoq1yAJt0e1fa8f
 oDN3sfSouMLYc+E69TdI2dH78vtsLBpGPeZJIRry8MUebm46xa9HmNaEVeovhcCUop9vo2QzzMzz62bg/YauVVPKGYz+uT1VYpYuIHMURn2cEc6QvWrNZeqD
 MIihHOCnTKpFQY5TJUkUXv2ggrTBWRwX7I6GCP22Ra0=
Subject: [Buildroot] [PATCH 3/4] DEVELOPERS: add Giulio Benetti for
 package/nvme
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index ef390db767..1c4b3729e2 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1364,6 +1364,7 @@ F:	package/minicom/
 F:	package/mongoose/
 F:	package/mmc-utils/
 F:	package/nfs-utils/
+F:	package/nvme/
 F:	package/putty/
 F:	package/python-libconf/
 F:	package/python-uvloop/
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
