Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4A2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YUOoJN8V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=auTtsfvf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A0A260A89;
	Thu, 24 Dec 2026 18:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfI6kT61nUg3; Thu, 24 Dec 2026 18:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EBAE460A7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135310;
	b=bZ1dySNgcWNFykYGnXN4rCLXZMX1X9upZD5lJHo6+pH7ZTdSl7LpoGflKfW9PU8wxeI0
	 dQXtDGVaLN8rMj8Dxv+ueBAnPyAHqDRNn9y6RTEDI8/CH6r1Pj0hsNtCkJUxrjrLZGChJ
	 tDA48OAHE6YMzZ0/77ueDSWBlhLOtc1PNDvVIowy6ykV5r/FQZq22lkuaRSOi8DTPC+VF
	 oCiX/EemLkcA4MxMKWLwKFfGPLyXD0ePdG2xec8tdR95fVv07cSmAn0Cuy8gAm9MCKRzu
	 XRLRiXFnOIe8Ip2y3mzZicpTR1sBgsSrLcmXjkA9XW/pc4FW0FKiLnw+5CPLjDn0PUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=N+DSLOqrl/nHqk4WnB/HBq68MrO/FjT2u0pBRtnDUkk=;
	b=Z5r+k18RQnc/jLmf3wZkg+naedB8FNE1osyto3o6UET0tBZQ9ZKdq8243DPw92h0SIMR
	 O0v+fYdeRKYsPu9pjlRJuJyUHHvKgELSd0cCrEerIhewahIFcJa0AMRN5pVtG5cNmlJSV
	 db7McIaborkjljOl1IaZuxKNLOffXsomc77LV9hIAb2dxtDr/8l83N48K5kBm8Ba5Nkb2
	 P6CI5+KCJkc0a5rhteygGFk9jMNfqLqqz3XCehGERK5uK8jR6bnw5v9416yjl+9c+1Ktf
	 Fn1o7+GAgyG4icfdYIYvHfYpc6NcaX0tr0aqI+UBRABwDEh0L6LjXoQAp21XvXHbCMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135310;
	bh=N+DSLOqrl/nHqk4WnB/HBq68MrO/FjT2u0pBRtnDUkk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YUOoJN8VCYiLTikcecDcIH3eryt/RvShidb4bgI+kyEKxQW9Jx9WL/4BQS9VHSuAa
	 nLiqHRL8DQ2Xe8DFVlzusbMgXLuagOk3tgHGZYsRwPo0qUynLWnqbifuMm8AZ7at+9
	 dqeGGT5gAMmUJFwu5f45ABFwJaLISktk083VniibGyJI+o9f364uDoyacZMaG3mlUm
	 RqKSF7xomcVE9bYbQ7gXSUfVaTuktz/Wyu/Dljx1UNLI2xftnw2X2cHIOiCrmYnkJ7
	 CwlnhAX+KoaYVsxN7fxO0yZN5QBvspc35zqLLW/NLp4//+lMoPe5CUhUwusPxoBGnl
	 L/6soXaJ+dIow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EBAE460A7C;
	Thu, 24 Dec 2026 18:01:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C5F8BEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 02F374074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oYFplZv-F9iD for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C46C8407F8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=auTtsfvf
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C46C8407F8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8IxRf1JFTWRgn8IxBSVv; Thu, 24 Dec 2026 19:01:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135302; bh=FJVNHhTnRcgUzs2VcGi67Lx72y3hqMcOK/1ZalxT3o4=;
 h=From:To:Subject:Date:MIME-Version;
 b=auTtsfvfr0NVP/O09HRDgG/JN570/neaPnay4MrY3YNtJVqfSpFxosVesi0htQxSf
 ExebbboR9heypWPuaab534Pvvix5T11ubpYseiXg2krxCwYXqhq0bnbtBe/l/WJTFd
 A8lMEKcRt81MJKDzFWHQrjoDCN3GTgpt+SYy9GP0Ase6dWYqbsndwIHmyGhg34ERg7
 Tu5JYWj1qKBpBxYeYrz0R3z3gE6acLoZnn1w6EbUhw7V7nrEk2Lra9z380/k9Zp/i4
 Q089PLQRrX31CO+U+J0BtL4wJaRLS7eCrfMAwT9iIWPjjhgPfg4tZz5gLrWr7nQSYa
 aUfmc3fKLKanA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:52 +0100
Message-ID: <31a7797e43a48948e8388fc3babd5135d6d59a67.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLNxidW9fmA59ngGgm69asMlLM71XFNSNLQNfWf6iCd0QvKM5t1uvZJcKbHcd5n3RWi+Wstu5XaH8NlPZjLy8PwSgexV6B0epUMDT0tE7Qmu6FwhMGl
 VlIvn1FIAj1unaHhaAKpWQUnmxv8pFAO/nLmmJlhdiOCJkp9ZOk4TNXMnwhrmyFc4XSUpBnOLerKkaaVj4aItfW9tJSiDvjcR8bMhJtQqHoHVfR0mUzp2HPo
 IBqxPJE879ViVpOcokqH0Q==
Subject: [Buildroot] [PATCH 04/11] package/keyutils: fetch the release tag
 via git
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

The kernel.org snapshot URL returns an empty file. Fetch v1.6.3 using
the git backend instead. The tag points to the same commit as the
original archive. Strip the tag prefix from the CPE version.

Fixes:
https://autobuild.buildroot.org/results/13596ed30b3481a7ebb48fbccfad128703240370

Fixes: ebce1630442f ("package/keyutils: bump to version 1.6.3")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/keyutils/keyutils.hash | 2 +-
 package/keyutils/keyutils.mk   | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/package/keyutils/keyutils.hash b/package/keyutils/keyutils.hash
index 35de0c7829..7ccd7dd553 100644
--- a/package/keyutils/keyutils.hash
+++ b/package/keyutils/keyutils.hash
@@ -1,4 +1,4 @@
 # Locally computed
-sha256  a61d5706136ae4c05bd48f86186bcfdbd88dd8bd5107e3e195c924cfc1b39bb4  keyutils-1.6.3.tar.gz
+sha256  5b986e626686db6a690d564b9869ec4da51434981e683d5ca3a6b60ff64e953e  keyutils-v1.6.3-git4.tar.gz
 sha256  f46409d4822b2457b39bbd0e7881eecb396130eb8320b7748fa7e9488970aa6d  LICENCE.GPL
 sha256  0d15593e3a8ad90917f8509b5ac1e4b5e5d196434a68029aa9dc0858a4a4c521  LICENCE.LGPL
diff --git a/package/keyutils/keyutils.mk b/package/keyutils/keyutils.mk
index fb387ed1a3..310a169e18 100644
--- a/package/keyutils/keyutils.mk
+++ b/package/keyutils/keyutils.mk
@@ -4,11 +4,12 @@
 #
 ################################################################################
 
-KEYUTILS_VERSION = 1.6.3
-KEYUTILS_SITE = https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git/snapshot
+KEYUTILS_VERSION = v1.6.3
+KEYUTILS_SITE = https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git
+KEYUTILS_SITE_METHOD = git
 KEYUTILS_LICENSE = GPL-2.0+, LGPL-2.1+
 KEYUTILS_LICENSE_FILES = LICENCE.GPL LICENCE.LGPL
-KEYUTILS_CPE_ID_VALID = YES
+KEYUTILS_CPE_ID_VERSION = $(subst v,,$(KEYUTILS_VERSION))
 KEYUTILS_INSTALL_STAGING = YES
 
 KEYUTILS_MAKE_PARAMS = \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
