Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F39606A323
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EXCYWwod;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=E2HszWPK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F81A6FBEF;
	Wed,  9 Dec 2026 18:55:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N-_QyqSiESSD; Wed,  9 Dec 2026 18:55:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8682F6FC44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842487;
	b=WqhYe9hI1v/lNhSr7BuRlmxYLcQuUffxyc/n69X1Q7llKmEypl+KopxIlK5OCSWhQ0Yf
	 ZpqQp5Ss2h9FSwPcErb8O+RFU7o5YdLmf6hIiHaXNHp5hZmYkADei7rzlSsyYK4U/zYP5
	 0Ik+2lPS9chZCwjlOCNbbiEs5hmsyNiPLtptS9eRnzB4Slw6m7zmJFZ1KkmvpUDaCkzlF
	 B9VzkAX9h0l2bvzBP2f0oDmMbixgl4M7GBbmJ6RlPJEq+Z+gIOH+SCt/Qkr1tnyhS/n+O
	 e4a0fn5GL2WtaHwCzFmBk1Ucbi3tW6fMKeZoM/5gxnnIq265Pez65MEjpt3xh+odlbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7cILtlEO9v4+xmknxzt1YRr1BcIRXp3KNeGZP+SFruM=;
	b=WoSZIZ8W2rn0EkOi0WiyU1lbRKBkzU/bOKDrZzW0iDCDTELZzyVnA5/pF+nSPu9zn+nC
	 +8/7ZCpawlaKNQSRLAFsF8aHfL08h+oNZh0ZcTJoUFDTna1oVtogVP6u/Q/0JKK4JjTTM
	 EBoF8v6VQZKQA1bELoVFOfDoZCv0zkmnTmvC6bPBh0RzLVQFcKmOdWAJ6f8AbNiMG4hbo
	 rkDAbYS4o8hwW7c0zMIizLeAwoeVeZzVFnxIgADrTwyCQTT+69AZl7EKsjLTZu6qgLPXA
	 jHO3/NjlOwMJB4B5snfdw+CaaoBPxYCRSQa4Uhx0iEh1bOHxRDVyY7sylfTxhkCIcBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842487;
	bh=7cILtlEO9v4+xmknxzt1YRr1BcIRXp3KNeGZP+SFruM=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EXCYWwodpgfKz1JFu1zhfAMoBB/iL0A1T7djsr+5yMA5/lqlH70Qc72nqdcsLVU3M
	 9B5YE3SbzLhuQVTXb+QEAGfvktW2jLtB9rzi3ETtCN5WQ3sGgP7OgTJaquWGsobMWQ
	 tINOxyPGsOJr6Y2AFUJvx2hs7jJxGkOCgIjUPGwNV9dR6XjPeljSsMAzsV51B1uZIt
	 kkFVugjtSUkLbTMfhMrn3T/vdN+NQNNdeIaa0laCG0BUsmh4+wzPJwqCSs+C7of2Vf
	 HRKiIpAtKaKrYDYo1fHjjtLIjaljM/5OEm17a3cl/GfRGr3tZhxdUw0mp5I/yeDjoZ
	 TcNmB6kn040Bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8682F6FC44;
	Wed,  9 Dec 2026 18:54:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A405F1BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 94C228568A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xnf6jTU6gjJd for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0ECB0854D7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=E2HszWPK
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0ECB0854D7
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:28 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMo6xKC5atleFbMo6x0YdZ; Wed, 09 Dec 2026 19:54:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842466; bh=K+nJ7efi43Fv0/K4QhyfmK1LHjKXOs+3MG/OjN2obmY=;
 h=From:To:Subject:Date:MIME-Version;
 b=E2HszWPK9APUJt6ai8cqzzBIMH2zVt3k65y++FRKCwP1ve4kqWOHeecVMeVWthXtg
 MtgL7C+M+UPn9V01Z7zEx/c2dwE4/vK66QEeRAbXPXF9w5d4JK1vZA6VhKTN/HG6zQ
 Getne1k5CcMwiZiYC2iC9tIhbr9kL3PHSSnSogPTmgKvU8isS4bBfrBOc6NLXkYVut
 wiFsmw5mpbTm1QLtAV4U8MwOpa8+rw7JrbFkZZmlgEPGbO4UuDQBKzFOBqWfdRm9gY
 caZeaW1aXvyw4oso6w6IQbTh3XhY9mliNFsTbANeBW6Md4tYuxlQqpRF2eh0jnF74a
 oOssfhuTN3Gvw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed,  9 Dec 2026 19:54:25 +0100
Message-ID: <20261209185426.22078-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNWOxSro1iSBD9QLjR+9bYu9SIBt2N9CeVB8IXDhcDw4u64KwWgaj34dS4ttkCsg9IFqUD3lnHxtJ30wiyAO1wfvWxUoPt68OIP9u21N2HksxhfyZROt
 QCOkUFyEunrM0dxJNwXOYkwFLQJrFOfrjfOJXJGeMY/cY53/FL3BbWreETvzTh2SZn6qad/CzuZAnW4IhJDHPN82m1XcnjFiVW0MfoZ5A1+cqDUD7kpL67tZ
 YwsuURNaWI3EpoeXQ/xMQqUrwrsYMSshGvEZOiS92oJPlL2c6y9ka3ZE8++mMBZ0
Subject: [Buildroot] [PATCH] package/sbctl: needs cgo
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sbctl uses go-piv for YubiKey support. go-piv talks to pcsc-lite
through cgo (pcsc_unix.go does 'import "C"'), so the build fails when
cgo is not available, which is the case on mips64(el):

vendor/github.com/go-piv/piv-go/v2/piv/piv.go:112:7: undefined: scContext

Add a dependency on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS.

0.18 is the latest release.

Fixes:
https://autobuild.buildroot.org/results/019/0199b5a032d1776f8998a648403c187ed6767252

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sbctl/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/sbctl/Config.in b/package/sbctl/Config.in
index 9c6d2e5858..6ea79bf642 100644
--- a/package/sbctl/Config.in
+++ b/package/sbctl/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_SBCTL
 	bool "sbctl"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
+	depends on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS # go-piv
 	depends on BR2_TOOLCHAIN_HAS_THREADS # pcsc-lite
 	depends on BR2_USE_MMU # pcsc-lite
 	depends on !BR2_STATIC_LIBS # pcsc-lite
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
