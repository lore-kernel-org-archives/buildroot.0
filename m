Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D070606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JSxippAB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=U9Qk76kA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED4FE81FAE;
	Thu, 10 Dec 2026 14:09:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UaQwYJkYgScW; Thu, 10 Dec 2026 14:09:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 366B781EC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911755;
	b=Dw7RIfBbVp1qF6rIESkDHmX+pl4APz13xo6fvcAnQ2WCWLRIgnkh5lx9GCE1UyIjeTsa
	 /HrFSiCLPSuO/7qRV3dthb7LcLBCs4km7kmis0KA+XGi8opgKhXVjV8UA/3BBLAcKO6+p
	 /nwk6s9p4TBe1fC2AusT1D9yoikPMlnB0Q6XtkqlLA4AEyffXhyOROepe0mxBRrXNSn7q
	 lo3aixdQWWFvMotAIgMMVKEaE+e5BSocYErad2ZrdSf9dprr9aT4FQDVocLa4vgYWVFqh
	 NL17B58PLtpB01JmHKdliZnXK+dbKz8NoPrhyiQ9O0bi9UKA04zmcfguaptjVZ5YUsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PP8fEYOGOofD9L8M+uMtpS1+w14JNm15dmnUY/AlUS4=;
	b=GKofOiFF9c8TpQiNB03NPRkOg8SOMNxyiLuVleoXbi2Iw/biQjFrLoDBtn8dAtTdfTlm
	 spDJYAbUwcYySzVGo+inHoKZp3hWatT+RrKPhuKYGIUo7M2I9Y/k2bdWWzgs5qwploW95
	 0U50YzWP7aDfdypVmWcyUPh5FVGrSprjBCGQd1XFld/uaLcZiVlKSPkeWJxx5PzqIqhNS
	 /BSBXbYyFw2rCcpXKIVk1pwdzXQcYacFMiJmMJBZiwzsG3XQbEz6vOYhY8mbN9nZhdRFX
	 QquDCv7Q+LiIMdi9LhUWy7hOTf0kN8jfYSVVLM+rPGn168rypooK//fT1KlhAsraNaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911755;
	bh=PP8fEYOGOofD9L8M+uMtpS1+w14JNm15dmnUY/AlUS4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JSxippABAT3zB7/BHMADdNZ9tyItl2/kw4/vkETjlUZkkbEH+i76bgMfu51D3nRiv
	 NW3hZJqq9CgtjaCAJqYICYOzioYLa/cpeJY4XWsgvcS1VisTxm9X0xrO+FOjmxRLnS
	 h0ofex5t5DRCxbXchU17oADZ2bIhp5UphY2Pt78eZ6rJV7ddFe1ax97NgzNV8hvWtu
	 0vmg145q7R/b6G3Gd1VBQjh6DHPPnPN07ykwgf883tsbR4RwfW5kdaYsI7qFdysven
	 Gsq5te6KtCACjVSj056Ildl5MwDKxAyfVrRc/6fNxBrHtZWlngzlkSblqLURjpyk74
	 LRmNB5l25EugA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 366B781EC7;
	Thu, 10 Dec 2026 14:09:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D64AB2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C82614060D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1j20njSHqam9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DB7C8400FF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=U9Qk76kA
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DB7C8400FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:07 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepWxconk6VShbepWxX6st; Thu, 10 Dec 2026 15:09:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911746; bh=/Q/+n4rbtuEMDMxSzae6CKcnARKxixCdE/pl/YcaILQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=U9Qk76kAThAGyODrqlDznDgK7m0h7aRUJpFpPMMkXAGWRbUgndYshpKvPqM8vo+Iz
 sKxPyAl7rw/xYNv0eU4NLCdfq8r7U32Cf4cVfZmOuKdwLLk287bLQASiUpSaTPQyAh
 g16Tbq9Czjvdb6gVKhjJDjazU2JqieNdgAVxdwN8e5iLjZzQIhYis56nAHudu0WS5z
 zn29p+EPN41u9WtMlNjMBiCgtSFe9A9rJxAnOmkAWawXu95k4x3fSkVJLx8jPu+9gn
 NVD+rF/Aqp9IraAAAp96FZtRKO3i1K2ae252mzSR+wxxEWpExSxPbKns3HjDzQ+vCn
 aFVXVKkA2FQfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:09:05 +0100
Message-ID: <20261210140905.1422220-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIqYadfXiy+kl0GdwY1hDJjjjp8nftN7+CN/s6MWJ7omvk/zM1UnaiXMDdA4ratj40hm6ducg/RPXVyFTsrCrMowJvL8ekjBa1Htr8FsGi0MIc8B9cmx
 cyOXB2sFg3dvqWNfVPSuMGFO/RNkqyEz0VQo2oPJ3XWyfoKRzvN1mTvffGXhRSh2Uw29A49wBY2jkk8Lym+MaihPNEThXw9gu9qynEctTyBEl8MScXXkYuQ9
 EH+8px/mRpr8UJvbzNJPK5t+D1ZtmBn2X86eFxuEjd/SCHFH8nA3kWl2JUZ1dQF1
Subject: [Buildroot] [PATCH v2] package/sbctl: needs cgo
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

sbctl uses go-piv for YubiKey support. go-piv talks to pcsc-lite
through cgo (pcsc_unix.go does 'import "C"'), so the build fails when
cgo is not available, which is the case on mips64(el):

vendor/github.com/go-piv/piv-go/v2/piv/piv.go:112:7: undefined: scContext

Add a dependency on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS.

0.18 is the latest release.

Fixes: c8dc265a9f0b ("package/sbctl: new package")
Fixes:
https://autobuild.buildroot.org/results/019/0199b5a032d1776f8998a648403c187ed6767252

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue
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
