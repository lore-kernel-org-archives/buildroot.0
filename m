Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE13606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 14:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hywWJ1q5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B5B5B40BD6;
	Sat, 12 Dec 2026 14:19:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TUqNaAErvtgD; Sat, 12 Dec 2026 14:19:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A697040BDB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797085187;
	b=IKia9QtMYi+Irh/vivLZj3Xwm85CMzUIoyQ9Bl2fq6SlFp34QLjU5N5kE4PVcicpv0S6
	 xYFEyixg3xSrXOGhwsWBitdb5NEdJ3AVC840Gl48ATz6frcTjytuL1j6+HvxQ1a70Ud/n
	 F8j86HCfa0wVVM1xP/CN16tfchdfYKQhrXBfUfeqxWVRyodHK4PFPxVN8Tx9k/HRJf6U1
	 Q0Fol21/C8r40kwuvrKkq/r5I5vveHiZCMax/MVNc/w6UYbjbMqsJvvvwiApfE42c/Yjx
	 braG7pa1xg+F9Tlh8wNqffOVost6H7MAm2w5/Ig0+ztguPWMKSu00hMVyLuq7BEinxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085187;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=/F/V6zuAhEwA9tZLpFhKCSr/hFMgiTRKv9roFh+FJjs=;
	b=UNKXLF3aFWr0x0kTva1KGyNykXm/46eaH6yPojSehGS4jDyhwxucFZNlvtojeKnIGUK0
	 tF1PIV8QS47vu8vLTQtOrkIYDXC5OWvxyMLApWMrxyhmvt0HBy84Xq2WiD5PS2BOHf32S
	 ATCpmhQnQVW2ptEOs9rN/eOB2bKayU+icJRTCzIGnVFGLfvN7WQaZAU9qYHVItFhOHAFz
	 w4zOFrE+7ppR29mkme9C7jdCOFymnqhEtGlC8OOIIPCKTAwDTQf3F/7SQC2zrkWTJMa4o
	 FlXHoarpFFgwa4EqHIXr/GzOG5VhhJ78hT8GiflobCgoItkhyh967QRn/FH3dAYqkBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797085187;
	bh=/F/V6zuAhEwA9tZLpFhKCSr/hFMgiTRKv9roFh+FJjs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hywWJ1q5GrB10PtuJ/SkCozhmlnDk8HXL9mbOX9qowUEIzcKlqO7HV27J3RtV/a5D
	 cDCfKO3lWjgdQjpy7Znc8oEcl7meggGjzxKMcf/0b0Ecl37MeqyJxDN11SIeAajEpW
	 Vlbe5Ce98Y30UuMi1je4uNxE5MV0PF+IG3tmn6g0uMNhEoE2BTDDhM+rTrv2L2PmU7
	 jWmJpy9K0lQ+aNLgryzcFOPExGQJm6IFRTOUKGpIQlZtzLO6FuykaRPL7AdosiDzOL
	 ajruyiYZ7pVsEapz/EouTiOQrPpJfQGopFTFL/hLHmZ64/NLNM14sdl/KuUzz20//2
	 ipTJvdW4MaPiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A697040BDB;
	Sat, 12 Dec 2026 14:19:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F3D5325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:19:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 706DE400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:19:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cmlPIxIlniMs for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 14:19:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5A23A40098
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5A23A40098
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:19:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 76A0BB0054C;
 Sat, 12 Dec 2026 15:19:40 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 12 Dec 2026 15:19:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 15:19:40 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211172509.1013890-1-fiona.klute@gmx.de>
References: <20261211172509.1013890-1-fiona.klute@gmx.de>
User-Agent: Webmail Free/1.6.22
Message-ID: <b642026a76ab9e361d09135098b63819@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/tpm2-tss: security bump version
 to 4.2.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 18:25, Fiona Klute via buildroot wrote:
> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
> 
> Changelogs for all releases list security fixes, as well as a variety
> of bugfixes:
> https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.0
> https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.1
> https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.2
> https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.3
> 
> Unfortunately not all security advisories are public yet, visible CVEs
> (from 4.2.0 and 4.2.1):
> 
> * CVE-2026-73980: tpm2-tss check_out_string heap OOB read
> 
> * CVE-2026-73981: SAPI returns wire-controlled response lengths to
>   ESAPI without clamping (Tss2_Sys_GetEncryptParam /
>   Tss2_Sys_ExecuteFinish) -- heap OOB-read
> 
> * CVE-2026-73982: Fapi_VerifyQuote accepts non-quote attestations
>   signed by the AK (sibling of CVE-2024-29040)
> 
> * CVE-2026-73984: TPM2B_UNMARSHAL_SUBTYPE macro discards inner
>   unmarshal return value, silently corrupting
>   TPM2B_PUBLIC/SENSITIVE/NV_PUBLIC/ECC_POINT decodes
> 
> * CVE-2026-73986: FAPI IMA Event Log OOB Read via Unbounded strlen
> 
> * CVE-2026-73990: FAPI Event Log PCRIndex Off-by-One Leads to
>   Out-of-Bounds Access
> 
> * CVE-2026-73983: OOB read + write via attacker-controlled PCRIndex in
>   firmware eventlog parser
> 
> * CVE-2026-73989: FAPI Policy PCRIndex Out-of-Bounds in Policy Digest
>   Computation
> 
> * CVE-2026-73985: Out-of-bounds write in
>   ifapi_json_BYTE_array_deserialize() due to missing bounds check
>   return
> 
> * CVE-2026-73987: ESAPI SessionValue Unmarshal Overflow in Esys_TR
>   Deserialization
> 
> * CVE-2026-73988: FAPI PolicyPCR Null Dereference via currentPCRs
> 
> * CVE-2026-109545: Integer underflow in SPI/I2C TCTI response handling
>   causes heap buffer overflow
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
