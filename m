Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF169606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 17:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d8oiRg0t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AD7F6082C;
	Wed,  2 Dec 2026 17:48:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Ooj45betu_J; Wed,  2 Dec 2026 17:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 201D1606E1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796233731;
	b=ZkW2ZS2viRUhKsayfeva8Cpn8WukBZURnHZ0RPLanmbZppLieuG+1QzZfboSq7x/3yPX
	 awsquGgaiaB5zKS77nFSopFoZAlX/JMrwhdxw5lopLVrFqfGbwAKIuDXIr8Obb9FnuXFU
	 0KCUab3vm0ZKftKLELNjKCvA4tU715h10Zay3aUqA0W6jwc4YCXWVITdxZTehlNk/T6g0
	 xa6DP4urATg6rj3Qt/OBzLvh6+I5RqekFLAtaFV21uxuzWl3mmPuBTZZ2nRWcTLmkYqc/
	 0l1WYRnpX/gphhpA0LEQ4n+AdcyKrCHMN6EzE64hcNS6BW7fFIe5IASh0l5Galisuuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233731;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=b1uP3zarIPASnwHofsMcfVKAURkVs9u8IYcqCYaxmNM=;
	b=IlFPPV+tcdMbmrhSSqIIxIpHNuuFoWX4U6EXs2zZzviNdD+TnoC6u2j9aRN2Ah4pKHhF
	 E5RnBeXl5M/DGFJTzlAdI/KpSZFVlvuN8vannH6IHM1kze0jYEz06bZaRs+KJgns2M0co
	 W5LmDyPbijGFw+nPvLnjSbZ3ca3XbE5ROnWOaMNrfuEmFHyXDyHCRZOq/j3qwITEPLK7K
	 cyJfhKr5svf9ahDJJ0PVP68ZOfLqHPlUe3hzlrNuQ9jM0llLSUOZAhDs3uGrNDIXxs4x+
	 G2Z6uK/BzseYg3cQ9oBoLZdfmQbFTovd3lCmdZuDnYMV5SMN3aPP9lTRVPusu82KQQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796233731;
	bh=b1uP3zarIPASnwHofsMcfVKAURkVs9u8IYcqCYaxmNM=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=d8oiRg0tJjJqAEqENp3lppkowayLbbD1aRT8gLgG4SqqHa+Fl9bCASnksHS4sWDoj
	 D+p7Xd7I7O5jo1RJ8j9oFej45MEd4kyvuOLF6lAxUh+w62zAgxoAyQPGtj8VvDT518
	 lntVOGP2Mki1ZeCmXPxm/+gKo0eWJ1l/EHsQ1boCCEHLKKf21CXHv8Jp7iadCOspuC
	 uqG/xZqmfLwNCXtqZjlZo4c8NDkxjrtjxL86aKqoUXj4PFYnMlEDSivJxi3N4sMdEV
	 VlN1YY6xWCUCBAgyK7NgoZYLBbysM8IxwPmg+o/DhAlsOg4Wg+Qe3QBoE/0alF9Jq6
	 +M4bGysnsoGBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 201D1606E1;
	Wed,  2 Dec 2026 17:48:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BE1172E4
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A2D1A80CA6
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OG9cK-nMZ_pJ for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 17:48:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCCBC80C95
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCCBC80C95
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 17:48:46 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796233725; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:BdmbKSbT+5VXPbG2fpnZCdJecFaM
 Q6FCAcuL0wcFhE+4DkZR/iNCsJKuGGUrY1b/e7iB0cdbTVnnpzhAoNOoADJhSoTaPPO62BrOfrp
 SYKtbIYvsdHEe30tJTgGoiYJ/zMCESL2MigC9GzHVqwjHHYhLJvi8v/ytm7OAWJPz9pT4FJBrH5
 Vd+fi47fyk89VnqvynkvbUNmXOSLmUTPn5jk5fQeYQxKC5qGrk3TwTdZrSMs7sGpzfDjtGp6OBw
 Nd9Js1TPqQP7la1ef1sEWkOwDp6CXSNrr4sl9vo8QpHJj3i3mC7YSQFIq5IDToU3xRZwbW+pRfK
 MIXEqitOJffIYA==;
Message-Instance: m=1; h=sha256: n8atpbCdeR4tH97AbBsYIHkrwfmcbsNo+YMXSqo/qRg=:
 XUkNGtYB7XxEK6zC1MrQTELi53iRPuFI24UJ5aRw5FQ=, sha512:
 iaIa6fDSz9pvHsbirbS/Z8rE7H6nylruz1BYTZOtdG+f7z7WqRDBXVZqKGbE14rYZZk4sV+0vlPGpWYl0xp+/Q==:
 2TAadoIlMETAC5fpiCr5yBB+WIlJnb6LNe6XzILwjPLA13YXt+0HHfqzxkA4oV+v9URPdC8O7TiVzkdOaWE4Qg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M6llE-1xYF8s3stC-00DnMP; Wed, 02
 Dec 2026 18:48:45 +0100
To: buildroot@buildroot.org
Cc: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Wed,  2 Dec 2026 18:48:37 +0100
Message-ID: <20261202174837.257117-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:caLdKNem+0/tK8SxMLF40I3nyKhNmesNY/kQOmQWetoIJW5clQF
 Rhm0Xbh4HcJFaR4TV1DS56HALm9nXa0fSF38IoJynhZRZk8bcA3XZOPcaJu7CBZhwmhOtxQ
 JGRDlHi3ytstjPU13JFyPeLLP9JSwncV4e76HMm5utNuWLWyc26XE4Xg2BuBDNdpbKyG0jC
 RTmC4TfYcgWxAFPzAts1A==
UI-OutboundReport: notjunk:1;M01:P0:pZPSTVwGlkI=;kGnm8mn1fTLMI0O2GKwA+bmtFap
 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
Subject: [Buildroot] [PATCH 1/1] package/tpm2-tools: fix curve ID for NIST
 P-521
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

The string values for NIST curves all follow the pattern "NIST pN",
except for P-521, where the "p" is missing. Example from "tpm2_import"
output with a P-521 key:

  curve-id:
    value: NIST 521
    raw: 0x5

This breaks other tools like package/tpm2-pkcs11 which expect the
"p". E.g. a "tpm2_ptool import" (which calls "tpm2_import" internally)
with a P-521 key fails with:

  RuntimeError: alg NIST 521 has no EC params mapping

Add a patch pending upstream that fixes the string.

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
 ..._alg_util.c-fix-the-NIST-p521-naming.patch | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 package/tpm2-tools/0002-lib-tpm2_alg_util.c-fix-the-NIST-p521-naming.patch

diff --git a/package/tpm2-tools/0002-lib-tpm2_alg_util.c-fix-the-NIST-p521-naming.patch b/package/tpm2-tools/0002-lib-tpm2_alg_util.c-fix-the-NIST-p521-naming.patch
new file mode 100644
index 0000000000..c99e41a251
--- /dev/null
+++ b/package/tpm2-tools/0002-lib-tpm2_alg_util.c-fix-the-NIST-p521-naming.patch
@@ -0,0 +1,28 @@
+From f7243e6ba3a7b1102e5d06e2f7c956b458907b02 Mon Sep 17 00:00:00 2001
+From: Moritz Buhl <moritz.buhl@infineon.com>
+Date: Tue, 1 Dec 2026 15:03:39 +0100
+Subject: [PATCH] lib/tpm2_alg_util.c: fix the NIST p521 naming
+
+All other NIST ECC curves are named "NIST pXXX", make 521 no longer
+stand out.
+
+Signed-off-by: Moritz Buhl <moritz.buhl@infineon.com>
+Upstream: https://github.com/tpm2-software/tpm2-tools/pull/3636
+Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
+---
+ lib/tpm2_alg_util.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/tpm2_alg_util.c b/lib/tpm2_alg_util.c
+index 42946752e..628a75beb 100644
+--- a/lib/tpm2_alg_util.c
++++ b/lib/tpm2_alg_util.c
+@@ -1092,7 +1092,7 @@ const char *tpm2_alg_util_ecc_to_str(TPM2_ECC_CURVE curve_id) {
+     case TPM2_ECC_NIST_P384:
+         return "NIST p384";
+     case TPM2_ECC_NIST_P521:
+-        return "NIST 521";
++        return "NIST p521";
+     case TPM2_ECC_BN_P256:
+         return "BN P256";
+     case TPM2_ECC_BN_P638:
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
