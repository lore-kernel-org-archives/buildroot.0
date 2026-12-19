Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30552606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WOOiNMll;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T90FD43S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A436960667;
	Sat, 19 Dec 2026 15:33:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lYglhjkQE3gV; Sat, 19 Dec 2026 15:33:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6B6C606D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694389;
	b=Kjd0cVYBckZBAQAGrEhFz5pgE/6sNwUxh5q3+w0h8Gx/vUMbVU/YlDCdu1Lo92qvOuvx
	 NAcXvFzdMPujTP4kp6CrdJJt9HhGYlusbLZy9ECwQDS4NW5bgHPgwHtsEDfWT720Swha4
	 85jbMpbhhF5DPjYESvX25z2H99XyP6dZtaA4y/ta+/w9wyGm6HzsD2MsG9mf/uL+XahRQ
	 A+RdusfQHxspLFLTf03Wy4MrFXSfXHBB42POJ9todCO4QunuIt35/FVOvnVdUXDpbXSJz
	 /NQILg36oAOMEkC3ZW6yOT+bfJ57iSimNwlCqKjm/33BD1SjlvjjQuMOeDOt8ErM0wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=X+NJwrIxa6e+hRcnTJdnOag7GWFP16Zih6RhRQP9DBM=;
	b=lu/lpL4ByQ0ZD1s6Ccg0GCeX7w8oF4zZ5U0esQ2M4j+XJWb/5rZMchqFX5G8f8Ijoj7h
	 JQtZo81AGcnN8w53hv4RpDCMYVyelJqsZ5Zy8BSnuCrp88UQoDsPkt9jrenp2NEzQExHK
	 cHTsMXdAC87udki+mdmlqTA6TNo4QEhcsqTpyg2Kf/GHKxb90UHBVgOPxR0iEMKXyGtFO
	 /4Q6A7uBzLSziCYTPJxVfg4Q/vfVJla3kwTXOsGWOzmJeLydtbk+6S+QHNfRqXaY4BTbp
	 B52eOuFdgQcnToznfhXd/snbPcvPuMnfU6/JvGbvCHqY5ZFtLtaVaTjzQWygrpXyXGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T90FD43S;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694389;
	bh=X+NJwrIxa6e+hRcnTJdnOag7GWFP16Zih6RhRQP9DBM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WOOiNMll5sXowcwuFZ5nxm+CFtVRS/6bGz0J0Km7lrN0a0rZPMypC9M7n/P9AcVtr
	 iU7xbsx424v+2ao7xS1iOqQje5dIRb5V6/5mOqiYk7m3z9dn9iRg/+nnKkh+eMMRKC
	 PSIF30V253F1iXgZPdQsyH2LAmS84QLUiinHr8w0XuHgqq95Rw4MHO3CxZ4Ak6UgQ1
	 S1aToE5ZuVvME++kWftVYiSrU97WwZyj6EJBEhwyP+3cMmgBz8h1EzMOsYknH0Eb5T
	 Y3/rmatVLRlfsJIIuvHVUUf9xF+SLTW2PPctyjcnYKm88/LAfnEfjtvo8UVXBRQQf4
	 8xqbyJT1Y6Amg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6B6C606D4;
	Sat, 19 Dec 2026 15:33:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 75E71349B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 73D0360648
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lccDw4YtKGly for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 647DA60663
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=T90FD43S
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 647DA60663
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQaxOEfx; Sat, 19 Dec 2026 16:32:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694376; bh=Opd68aj/FUCVOpQ73a7I5Osp0is3zOKdRRP2EpONE9w=;
 h=From:To:Subject:Date:MIME-Version;
 b=T90FD43SsmWNN6mSwkl+GOlE1EH+DgiOjmgPxYpedgtSSORs4b9NkjfFFAgX54GvS
 CFQH9gFH2MTdIyf1r0tfmz98VZzpH8ARXfBT5y2PedzPkSEH/JvIIwco/OJbAsRtb4
 mdc75Bqv+/YBr7gfbQl9qJpv43gZlA2rxRqxp9aeXuumvrLTRfzemewAyFYwgushTB
 I9Ktt8bBQ6+2D8MnXDDrnWhCAwkyirCv5OWkMc44AI4YcYNle6IPGz8Gg1dKMMNJuJ
 5mFYrlfxKPf9ZR3X08LpWec56JvUwcNMUO2DAxmmYRv7g5UV49gNW18wLsxrcMV1Os
 9DzKhEDHZQ35A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Sat, 19 Dec 2026 16:32:37 +0100
Message-ID: <a88d828c080f83e1626cb5656d5426ae9e967a2d.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJhjnaW8801TqgmE9Zq0VEDkRTLqSFWqw5+ELC1i92f3VjaY+bW7bV1ELKSjeqFNa5yjidBLn/DYtONAFgN1URGMsH7gP5j65u5iSNehPBRexx9ZMcWs
 2RDBIrv/PAPR9sGN1JBlr+3HaqDsAUpIa2DgUHUW5FIFDEN58C+tJlrEON9tWSbmALdK+uTk9jzBhtuurcrWvHWwUWKLIbC3iEj9SHRlD9LRcEL0s9ZSFHlC
 keZ3/C8ZRNEbbgOkWK0eOzzIrYTbxHvY0z/G+qVIBKk=
Subject: [Buildroot] [PATCH v3 06/15] package/llama-cpp: fix build without
 tools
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The unified llama binary is built by default, but it needs libraries
that are only built with the tools, so without them the build fails:

app/llama.cpp:1:10: fatal error: build-info.h: No such file or directory

Build it only when BR2_PACKAGE_LLAMA_CPP_TOOLS is enabled.

Fixes:
https://autobuild.buildroot.org/results/176/1760eb85232f59243694663fefdc16b1efa584f3/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- no changes

 package/llama-cpp/llama-cpp.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index 8044ca05b9..3dfc82813d 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -43,10 +43,12 @@ endif
 
 ifeq ($(BR2_PACKAGE_LLAMA_CPP_TOOLS),y)
 LLAMA_CPP_CONF_OPTS += \
+	-DLLAMA_BUILD_APP=ON \
 	-DLLAMA_BUILD_SERVER=ON \
 	-DLLAMA_BUILD_TOOLS=ON
 else
 LLAMA_CPP_CONF_OPTS += \
+	-DLLAMA_BUILD_APP=OFF \
 	-DLLAMA_BUILD_SERVER=OFF \
 	-DLLAMA_BUILD_TOOLS=OFF
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
