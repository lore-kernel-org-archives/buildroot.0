Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD0C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PxKvZx2N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39F1660AC4;
	Fri, 11 Dec 2026 13:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9o-OYbWFNtwo; Fri, 11 Dec 2026 13:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EC86C60651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996393;
	b=KgWWWpvlW7U6GhH9QTrZXSw+W1REjc5FUWgo3fHVIsI2zlNSqzZbtuy1b06ID6XrukjR
	 7Ien4twsxDVwf3uQbGy7UYkiZM5AOZFtyFsaa9VD/nG4au3pcOIbCUUFcFgFsV2JYyZkj
	 6P1hesjGWdyGDicmFA/OfifA+Xc7vP9k/ya4NRaF4tURcBUrdX4CjD62mSpPhE6/INiWn
	 Q4QyK6l+HmiDuUrKmFow+njgBnFVWiBBLG0jAQndmOkVoFKZyem5Q1WDlFJPIx4YO2d9w
	 ovQbR/MvnFfAohWDJPHIf0zBMDedmfmW3r0HUZpfL0dmBqA3p4z8oe4r8YRqXdtH0hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jw7oQLcsULZmdMLDU0faG5PBx5/Ai8p2N0yN4rt3d1g=;
	b=FQ8b8+SnSxUO6xFwbr1MIDOnB6/dt2WeEq4dJcMEddvCgsT5V6cxJ1Bi6+qkF38Ev4T4
	 Y2U+5csgOsUjFhXG6Ax60nrqlCGzzEax75rWtCvB9IK6JwXsrTlA8nnH158OUwVZWJo0x
	 H+zNio3OI9StCc6jKJCdcIlIiuRuXRUE72WaBRHcRhVhkgdprEYe48WlKSeSVRknblBQa
	 vxNamSc/PHQyArbVJoNZoXqMXwLsHbNY0pJp4jZJ2N722+b+LlFJWBYJeiDd6IkqnRabi
	 76SujNclG9+coGWVaTH/fEWGZlkwoCC3Mtwz2OtBVdolXFbDx47sTVNgVPd+fXZHlpw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996393;
	bh=Jw7oQLcsULZmdMLDU0faG5PBx5/Ai8p2N0yN4rt3d1g=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=PxKvZx2Nm36oz3xZTQCj2BX8t9/fF4OMfIv9LHI/rdZmK+mjGJ8s2M6elY1+8llQw
	 tLYlaSrMtKJVIdQUabDWTu5KjRpfQ7E3XgHphx0BYloNCaF9PlidPzK0nzf5X8SQva
	 jPEMFjPf7Xsb+LKd04zRp9HjeTnU/ikOBZyH+3mQF1tWuRrMnzWxHHyUebIJrdiiPW
	 6pGF99Ez9zP8QT1jkVEe2gJg3fvXkJV/DJ25T7kTsWs4dvP48NPD2aZZRxEEHVZIb1
	 eiyvaYkrCr0NVDpZMPzYTKzETh5rD1HPDcojfPSGIKq1xQzBiAmhChiLYyvYvC3sqf
	 /gVGwfpGNdoQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EC86C60651;
	Fri, 11 Dec 2026 13:39:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 60004325
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 522C840B46
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OPYT8m9LJB53 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:39:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BEA5540B44
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mwalle@kernel.org;
 receiver=<UNKNOWN> 
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BEA5540B44
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 76EA340623;
 Fri, 11 Dec 2026 13:39:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52C91F00A10;
 Fri, 11 Dec 2026 13:39:47 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:24 +0100
Message-ID: <20261211133936.3760767-2-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 1/9] DEVELOPERS: update email for Michael
 Walle
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Walle via buildroot <buildroot@buildroot.org>
Reply-To: Michael Walle <mwalle@kernel.org>
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>, Michael Walle <mwalle@kernel.org>,
 Arnout Vandecappelle <arnout@rnout.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update my email address to the kernel.org one.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 DEVELOPERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/DEVELOPERS b/DEVELOPERS
index d661b038a5..5304e8320c 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2518,7 +2518,7 @@ N:	Michael Vetter <jubalh@iodoru.org>
 F:	package/jasper/
 F:	package/libstrophe/
 
-N:	Michael Walle <michael@walle.cc>
+N:	Michael Walle <mwalle@kernel.org>
 F:	board/kontron/smarc-sal28/
 F:	configs/kontron_smarc_sal28_defconfig
 F:	package/libavl/
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
