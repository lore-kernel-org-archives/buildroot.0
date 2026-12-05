Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204CC606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 16:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J2DMFojp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0B2681153;
	Sat,  5 Dec 2026 16:07:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TjvtDfP4MSLJ; Sat,  5 Dec 2026 16:07:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59E1581157
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486871;
	b=tYXxgi34wniQo9zpT43+x8q4twb/Ez4Ir0A8+aDsasu5AulOa3ZutNSJFyU3xeHMfxy/
	 B8KlxM1cS3wYFFTyevSLVV+FqkW8iSDEAgj3h65ycsKFSmudY4hgdX6Zj6MJbjTZkTHFL
	 gR8jA0pzHH7A+DE/EadVq6stLxGsbaQXbnApInIWCCuq8u38Fm67iP7G4c5HD6T0cHJEy
	 r8gYuEj/97tc745roLjIGWG0VZldeIBaGpf1gUuj4xMgnia0VZc0SwfaGM/IN+08vPRdk
	 HK5PxiVFpTsPzobDPCy5rkUtUZgcNxEyS8ymcMcTjSLMM2hMxPwfaf6tF4d3C79kI0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486871;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DXLWQTpCsJ3a1CXZW2p2JZpjX+T4bItg+aiZ0Jb9X5M=;
	b=oaKKuXa9nBiui364NNJrd3VX9wemiJppx+zI4pewJBBEsg/VyuAHBfcuN2eXEF03YoUW
	 V0N7dVQfrD8toOLZxkUsvi+0o//AMzbhi2LX5pUIXa9ZPsMVo5n8pJdcrzoGQDStAsQWq
	 TyUPEWElvuwKsDEj76qVpmHJIEPxNmyDt7fqGeMBfno7yCNHyX58uRG9LaFk+PAk88QnF
	 o0g7ruxS3HPm1YJG49JerpfRb8S15i3ihYjiZL+35IQlbjKOe0+qxOu9b0FpfBr0YisVR
	 4As0NZRTe8b464tlgJWabaYOz6LSmal+9drSH5dhjG243KU0nmU5lU53lnljaEnsLrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796486871;
	bh=DXLWQTpCsJ3a1CXZW2p2JZpjX+T4bItg+aiZ0Jb9X5M=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=J2DMFojpDK3fht8OoQHMGpJdYLtJE2p6N7ralx9Fk+KCnDhhmevmfLn9qXJapJvjJ
	 B9f5J/v5hOrPOoVzS63a5VtMybkAIxCjFQH7jWeTktlVowKNEzm20W4crCiX7+X4hM
	 SfSgEYfSpEO+2Ux/e0Ho8idk4H2O/xglQOFL+W0bgWe62PGm4Ab7SC9rP1AVmWYRst
	 A/POsogLVPpkwB9mQqC5dOi3teLyS4VnqoXzyj3IUcX042WUkibK6KVZ9DQpob5wss
	 DS+Ro5Z4qJxRPJC1F4lv032/V4+Cd5xF5TzsnmX3qrFsCeroUvBV+I0sdAjZEs0GPO
	 yUtOsQS6GKfvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59E1581157;
	Sat,  5 Dec 2026 16:07:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 01A2D2BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:07:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E77B1400AB
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:07:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6DsKg80GswUS for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 16:07:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BA67740063
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BA67740063
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 16:07:46 +0000 (UTC)
Received: from bubutux.localdomain (ip-109-41-112-86.web.vodafone.de
 [109.41.112.86])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id DAB8D2C84DD9;
 Sat, 05 Dec 2026 17:07:43 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 17:07:30 +0100
Message-ID: <20261205160731.15207-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-setuptools: remove obsolete
 wheel dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

setuptools removed the dependency on the external wheel package in
release 70.1[1] by vendoring most of the wheel package.
This means the wheel package is no longer required to build setuptools
or any package that's built with setuptools.

Fixes: ec052de2fb744ebfa3de700b0d7a900e509cd660

[1] https://setuptools.pypa.io/en/latest/history.html#v70-1-0

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/python-setuptools/python-setuptools.mk | 2 --
 1 file changed, 2 deletions(-)

diff --git a/package/python-setuptools/python-setuptools.mk b/package/python-setuptools/python-setuptools.mk
index a74db0e592..350eae2d62 100644
--- a/package/python-setuptools/python-setuptools.mk
+++ b/package/python-setuptools/python-setuptools.mk
@@ -12,8 +12,6 @@ PYTHON_SETUPTOOLS_LICENSE_FILES = LICENSE
 PYTHON_SETUPTOOLS_CPE_ID_VENDOR = python
 PYTHON_SETUPTOOLS_CPE_ID_PRODUCT = setuptools
 PYTHON_SETUPTOOLS_SETUP_TYPE = pep517
-PYTHON_SETUPTOOLS_DEPENDENCIES = host-python-wheel
-HOST_PYTHON_SETUPTOOLS_DEPENDENCIES = host-python-wheel
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
