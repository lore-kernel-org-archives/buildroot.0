Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD995606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QfWe9jWF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACAE481099;
	Tue,  1 Dec 2026 18:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NPHbmzfDgTQ3; Tue,  1 Dec 2026 18:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC3E080FF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796148585;
	b=CRqPaDaw9UulrAxceKPTOcedunVhwryB6PWmCYB40MkVIPICep+e+jGf7Dv3um90wDVT
	 ndpu8SnM3YfJH6HgwUEOgvyqggIaF1by5e6tcGqtXBET1v4t/8gmTB+SCg1E1eRHnPP+j
	 dQVUvdCotuyaSKk1XZB6AFMg6/CAR9neqB45Du78BAqVbCTPycI1naq81kbuq+129C+Mk
	 4WXzRJKr+K5G/PveC46jg9VcInlK3yJsdveDVZgu+q9LOVYD/IChTrgu1gizzEfxJ+rWO
	 UAC7++Oc6Wtuts58auHVkuZNi8ZgeHPATGTLu1KqDzay80pFjpJM7vwTgW2sLq4AQIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796148585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vb6ltcq6UEHuROBe3WXYsWn6TpPtY6S8B5Sn5SdPoKQ=;
	b=s+Ujbz5zRtBNGSRrA3znwVwIlmXkTdGIQfHaCQXxZy8Atoz2BlI7dnFSvsBAG7I9CNSY
	 paOxSgrV8Ixs2DipJaCKD/3SmU9i0bkBYbDRU7ATF5QDHxBFdk9Cl2FS9xGIi0V1XUdpP
	 ARB9UF+AafvuGU/5dEgnO1hh98XeUOZFH6u0KIIyUqim3XRB85u0ltyQ4B6MOQ1XMz6mW
	 HgIQTy8hf4ZcdXDNetwwDhrQFOwwy4k2akuKn8CuL2UOOCk8gT8xyl3nOF2aKqPO2Dd7R
	 mtP6R6/jVJa38FBb6I2bgSgdfJRIX2q52KW+knY7dS+nWsZbjfTekRaGww3yLHG8gaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796148585;
	bh=Vb6ltcq6UEHuROBe3WXYsWn6TpPtY6S8B5Sn5SdPoKQ=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=QfWe9jWFTBfSvSkKxyK657J01aPNK20B3O5wsMJSU+Tg+DE7VnJVJTuUFwleK8gsk
	 oakpNgfUieHqg8B89kxAMAxaG38Jb1eAViPL0ApIDG4omn/sIoOoXUnbBOCo0pTlSD
	 eedz9plAp5+KE7rbTKrMwRd043mqXKuqG1EoW6kGlp4wOWwSn63YwzkzbyQukWKd9M
	 OowbSMR/b6q+euVvLmznU6gIxt/iwCH17qrn0M+Ut3tRvkUyNKdX71nLSLsTSeGyVJ
	 7ODouXHFXKOn06XaklmZK+zXbmCQVUUp9QIym1JQ8a9TWlTGg6z5eUfvonSRWSmyXS
	 L28uwUeBO+rDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC3E080FF9;
	Tue,  1 Dec 2026 18:09:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 730A6325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:09:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6476D405BB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:09:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HKekn71mi7ej for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:09:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3FC740555
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D3FC740555
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:09:41 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796148579; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:O2wPDOwCfzQbHmVNmsjM4z5l/4wI
 AiMfuCIENOnap35E38fzow+JkNEV/xPePwIc8b2cqkNb/7lKL0DLkenOi7FR3HIaw6OZd/t4ciD
 f7LH1JaPyvBnt+dHz7z0mepHQY5Wsf8HDJ8uvnCqzvX+HNQsh9Hzm6hUEYsAvnSP2KD7xU4nvIH
 qh/bm1ws8GIDfQby5hDKfDJ/ylkuWKX7AQEJCQDYf4AjEVTljEtE/WHos9mJ5AfNlOLv5z3ldgp
 QMVJJH1SO3swZNOxKpmHYjz1lAxBqZEBwLag1IjzpEHr7dT5sZ0YCxXCZ7YUnQOJe143VmqUHhS
 IWOUAEAok+oRlw==;
Message-Instance: m=1; h=sha256: 0u15XyR8nDp1YoBA8VrdU9YL7bwlJS+/S0HpF+6N1oo=:
 Knv77GVH3iie03+go/e2C4A8HzZT8CSCmeHX78k1mPI=, sha512:
 /6vjY6Uw83h5YIYRR06R39F04O73ptQyqWFgKymnZLlHE+/f50Fpun/S/TiG0xvHGGvbaKhq/DHaSIhY2ebHpg==:
 0cM8nvQjvBxALn9lrU8JKf6baGMYY6Gq8CD4Sm7B+1UELy+wQ6br8v3Qkb474QNujrGMI7y6rVWD+rYUOGJhtw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MybKp-1yQHqI0fHR-014W9z; Tue, 01
 Dec 2026 19:09:39 +0100
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 19:09:17 +0100
Message-ID: <20261201180917.4109727-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:vsyEKa7bp6jGe9gJ+KbO/bxoiMTFg30Rce2VOTs6LYEYfxG/9CD
 +YPk5aklpd0fatGoflFDEMqUxZbaAUu/ns0baVgJtGTWsfFsuFqi+Sc2sfwTTHCRUcibOH8
 SMSU/5yKyrTTXpF4DpcZtsav9NUhG+c3JT27VqgYpWUtF59gJJkcAaS+9IAVzz5Mwkq99Vk
 t7VTvVcGAZsUS5F7LcABw==
UI-OutboundReport: notjunk:1;M01:P0:3GBNkKxsMP8=;ghA7CXyQIApu8vIOgBLmh7OigZN
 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
 hW4=
Subject: [Buildroot] [PATCH 1/1] package/python-tpm2-pytss: remove obsolete
 dependency on python-asn1crypto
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Romain Naour <romain.naour@gmail.com>,
 "Fiona Klute \(othermo GmbH\)" <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

The dependency on asn1crypto was removed in 3.0.0, see:
https://github.com/tpm2-software/tpm2-pytss/commit/91a4fcea50d616bac26a1c9137581c5c2826aea7

Fixes: ef347d2bd156e7b6cdd984dd7b3d888cf78f8e5a ("package/python-tpm2-pytss: bump to version 3.0.0")

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
 package/python-tpm2-pytss/Config.in            | 1 -
 package/python-tpm2-pytss/python-tpm2-pytss.mk | 1 -
 2 files changed, 2 deletions(-)

diff --git a/package/python-tpm2-pytss/Config.in b/package/python-tpm2-pytss/Config.in
index e66df9f0b0..f95b435912 100644
--- a/package/python-tpm2-pytss/Config.in
+++ b/package/python-tpm2-pytss/Config.in
@@ -2,7 +2,6 @@ config BR2_PACKAGE_PYTHON_TPM2_PYTSS
 	bool "python-tpm2-pytss"
 	depends on !BR2_STATIC_LIBS # tpm2-tss
 	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS # python-cryptography
-	select BR2_PACKAGE_PYTHON_ASN1CRYPTO # runtime
 	select BR2_PACKAGE_PYTHON_CFFI # runtime
 	select BR2_PACKAGE_PYTHON_CRYPTOGRAPHY # runtime
 	select BR2_PACKAGE_PYTHON_PACKAGING # runtime
diff --git a/package/python-tpm2-pytss/python-tpm2-pytss.mk b/package/python-tpm2-pytss/python-tpm2-pytss.mk
index 81efb5be04..e95eb0a852 100644
--- a/package/python-tpm2-pytss/python-tpm2-pytss.mk
+++ b/package/python-tpm2-pytss/python-tpm2-pytss.mk
@@ -12,7 +12,6 @@ PYTHON_TPM2_PYTSS_LICENSE = BSD-2-Clause
 PYTHON_TPM2_PYTSS_LICENSE_FILES = LICENSE
 
 PYTHON_TPM2_PYTSS_DEPENDENCIES = host-pkgconf \
-	host-python-asn1crypto \
 	host-python-cffi \
 	host-python-cryptography \
 	host-python-pkgconfig \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
