Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34B8606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AF+kdsmH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CD22808FC;
	Fri, 11 Dec 2026 17:26:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7J08aO8WOys; Fri, 11 Dec 2026 17:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F27C481E51
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009994;
	b=H1KjiVMHzPdFj7FVJOJccGxQNKJHaIlXQ0Hpjk+4vQw03xHIjXrHSf456Ykfs3PawBl0
	 Dr8R+S3C+7LqfBTm2SpNe8UxkQF1Brdw5Gpr0DG8F/49KGfn2tdQZVBDA5AM0znkxgbsf
	 /jjGhTLDoZ4vRKA0ydxX0uO71I6FdYq5fGsZPi+H5YZ2Xz+SJx9SF5uaHbTt0ztKoEyeh
	 czpbc2KxXfzy1lrXcXqH422GAsrJcgwjUkIb7mZZOk8O9NIf2WMYPbTIQtoPdZPXIy1PB
	 7bfE/7u2JdvQbe1M9BQXmiLUGyZdEdTje3yG4UNm4n2YKlMRVw7leiYmwCIg7CqAjPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=x0X6JeV/EyCUYQUlLl4R3qIvbO7gFSmQ5EMHa2tpb4c=;
	b=nIEcsARFLCO++TNOh5jdk/esJIU6vS9SRDEKRfRgPqckwHdTRin520BlZkTPVWIB1THi
	 3ounQ7r8bwq+Fr0IMF+ekOXUt2Ur+rcytVbCvvekoQn+5cp7JfuyUFvMDtVKEIPRZpG/G
	 RDR+iYruIF6fAgzHFsKwfIsbMD3Sp/5VrwYNMUE7nDkiFAzzc4RMJMh5hjjU9AlIm8vK6
	 5CCPDp7q+XH9vl0rE2VVJJEduwfMwatMtkw8nv92pB3ppks84F8urEO5QU62X43HiSw7L
	 WTyMQezx5vDYaEPSWvfxraECjeBoqG1l/kOg61sq0sL7JYra6xEqLzUZIXvGyxjJhvw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009994;
	bh=x0X6JeV/EyCUYQUlLl4R3qIvbO7gFSmQ5EMHa2tpb4c=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=AF+kdsmHVbGlDK2lTCEsN0DVRN/TjGtwR7J2oC4Dv0m2GGn7dCyFORNlWqdFDn65A
	 2Vd+dRedh94eL1GPAGCk6I94rCi8nl8BsqqYE4zRsMkP4QKzMcR62bzWjUxIu4FQmv
	 azr3MDBnjdwPSGn4F3ocyGxFaRwH/Ms91RQB0YmF+shubj4UAGD3H7fbM8DVYimPOe
	 MBCV2lJEtI1+wp4je9nGjFd324+3z6xau3AVM+JNhKSZvRbn7nUsZq3Whr5bwkqErK
	 HWy9opuvmkdweZh0j+zYIqIrBj2/VfRTZyMfld8XxUEpf1I/l58wvzqzXnmcIJ6tAF
	 BHLWzPUJ4oaKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F27C481E51;
	Fri, 11 Dec 2026 17:26:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0652236A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:26:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E02D5400F2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uxApf_C2XeNb for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1DCE54007C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1DCE54007C
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:26:29 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797009987; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:IzFW1npQtcq/VnnpRLzU81+uIrR9
 t+bNv1XJK7sz0CCVTo+UQOu3o6kp/3Db/MNivzjFADap57ZZj2YH6R7jMTqd9Ur5Ky5YsaBm9AI
 TBHc6WekV3Zce4QRoTYntZTpq9k6hyh7B1aaZFmjQb/Z4yjCwoB2Mk8tr7Mm9wnIv8vF0n9bwrg
 3KB6qpkV5nV8YPpDvecLP50AkxKhDcbwRM6lOxYgtSehYGK5VRNQJo2Lgq7/zC9HChraik8eyEw
 qjn/DemYwrBqfsMVxEfYm4LSAwuSQH+VkeuAPmZXfSVBhvvmgBEZkHopnv4jJFrFnfz0AlCtbBL
 /XDFDiGs0bkDNQ==;
Message-Instance: m=1; h=sha256: D25CvdZi2kAwdluWKRsVu0JY6OkfnY5tQ7IEL4Iq/qI=:
 jPHxXtSEihCie7vFKOXN7tpMvACorNC66G48PIJHwWE=, sha512:
 Z5BRk+kkuqltZrreDm1Xvl+oPYPyNjnr/v0dodSw5vQrRePsZAh19Mr2o+kPPdzb9zfdHCtXhzQq2EP9aF3hew==:
 A6IUxYisrBK5BHC5Xw0WPgX2oShH2YsqGL7ZUsD3/aZlCtZWu1gVbPILy9WmjOmK9fXNfUdmsIJxrAzu5zvWkQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mq2j2-1yGIld0vmk-00n7gD; Fri, 11
 Dec 2026 18:26:27 +0100
To: buildroot@buildroot.org
Cc: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Fri, 11 Dec 2026 18:25:09 +0100
Message-ID: <20261211172509.1013890-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:t8ulNMIKy/2cFi6jvdefXLm5XpsXzC46iXk00iNoA4Shz5aTX6C
 FIdyTE8q5B6h9k4N+vGjfeB7m9tKBxwv+4mg0GTJEkvdVDzO4y4CMZpobH4W2RI1NzrSwul
 mo/ejQt3oUl0v9Vb53TNwNkrlnTzkUHv1ifTdPliQyz2/P8F+Ie8oMg77ZUW+EY3HWBRE4Q
 sNNhdFFQQ+HkjDC1G6AMQ==
UI-OutboundReport: notjunk:1;M01:P0:P5AOhd5OS3Q=;hzFeyOGPS3V6MkQq1vROdf0HldU
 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
Subject: [Buildroot] [PATCH 1/1] package/tpm2-tss: security bump version to
 4.2.3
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

Changelogs for all releases list security fixes, as well as a variety
of bugfixes:
https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.0
https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.1
https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.2
https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.3

Unfortunately not all security advisories are public yet, visible CVEs
(from 4.2.0 and 4.2.1):

* CVE-2026-73980: tpm2-tss check_out_string heap OOB read

* CVE-2026-73981: SAPI returns wire-controlled response lengths to
  ESAPI without clamping (Tss2_Sys_GetEncryptParam /
  Tss2_Sys_ExecuteFinish) -- heap OOB-read

* CVE-2026-73982: Fapi_VerifyQuote accepts non-quote attestations
  signed by the AK (sibling of CVE-2024-29040)

* CVE-2026-73984: TPM2B_UNMARSHAL_SUBTYPE macro discards inner
  unmarshal return value, silently corrupting
  TPM2B_PUBLIC/SENSITIVE/NV_PUBLIC/ECC_POINT decodes

* CVE-2026-73986: FAPI IMA Event Log OOB Read via Unbounded strlen

* CVE-2026-73990: FAPI Event Log PCRIndex Off-by-One Leads to
  Out-of-Bounds Access

* CVE-2026-73983: OOB read + write via attacker-controlled PCRIndex in
  firmware eventlog parser

* CVE-2026-73989: FAPI Policy PCRIndex Out-of-Bounds in Policy Digest
  Computation

* CVE-2026-73985: Out-of-bounds write in
  ifapi_json_BYTE_array_deserialize() due to missing bounds check
  return

* CVE-2026-73987: ESAPI SessionValue Unmarshal Overflow in Esys_TR
  Deserialization

* CVE-2026-73988: FAPI PolicyPCR Null Dereference via currentPCRs

* CVE-2026-109545: Integer underflow in SPI/I2C TCTI response handling
  causes heap buffer overflow

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
There are also 4.1.x releases, but I think backporting this to stable
is preferable because it contains additional bugfixes.

In my tests using package/tpm2-pkcs11 and OpenSSL with pkcs11prov
(PKCS#11 provider from package/libp11) RSA CMS decryption worked with
4.2.3, but failed with 4.1.7 just like with 4.1.3 because tpm2-pkcs11
couldn't establish an authenticated session with the TPM. Oddly the
old pkcs11 engine (also from package/libp11) works with either
version.

In case anyone wants to reproduce the decryption error/fix, make sure
to encryt the test message with OAEP padding, there's a separate issue
in libp11 that breaks decryption otherwise [1].

[1] https://github.com/OpenSC/libp11/issues/693

 package/tpm2-tss/tpm2-tss.hash | 3 ++-
 package/tpm2-tss/tpm2-tss.mk   | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/tpm2-tss/tpm2-tss.hash b/package/tpm2-tss/tpm2-tss.hash
index 891c1285b0..bf176028d6 100644
--- a/package/tpm2-tss/tpm2-tss.hash
+++ b/package/tpm2-tss/tpm2-tss.hash
@@ -1,3 +1,4 @@
+# from https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.3
+sha256  8c383fca3ccc1c37c4103ecc7b10e8bfad5663bd4968237d02e9fd8367c8dae5  tpm2-tss-4.2.3.tar.gz
 # Locally computed:
-sha256  37f1580200ab78305d1fc872d89241aaee0c93cbe85bc559bf332737a60d3be8  tpm2-tss-4.1.3.tar.gz
 sha256  18c1bf4b1ba1fb2c4ffa7398c234d83c0d55475298e470ae1e5e3a8a8bd2e448  LICENSE
diff --git a/package/tpm2-tss/tpm2-tss.mk b/package/tpm2-tss/tpm2-tss.mk
index 9bb3b9d677..aa66032b34 100644
--- a/package/tpm2-tss/tpm2-tss.mk
+++ b/package/tpm2-tss/tpm2-tss.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TPM2_TSS_VERSION = 4.1.3
+TPM2_TSS_VERSION = 4.2.3
 TPM2_TSS_SITE = https://github.com/tpm2-software/tpm2-tss/releases/download/$(TPM2_TSS_VERSION)
 TPM2_TSS_LICENSE = BSD-2-Clause
 TPM2_TSS_LICENSE_FILES = LICENSE
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
