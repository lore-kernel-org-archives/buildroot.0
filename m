Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F872606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ju+awS9f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Cq47pz29
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51F2F40B85;
	Wed, 23 Dec 2026 21:50:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i0nB6oEDJrOL; Wed, 23 Dec 2026 21:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8133740BC1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062646;
	b=dvKoVeFY2kBaOXo/SeCo/TQW7UwhCNC1KkDsMS0fxcggMCbdJCD6ExqYMm9/iIgV0siH
	 3HuFcjUwpTK91scciiVkXpkU78snB5/mIU+M6txOYVKEyBxBJMPiXdNtuh+RuPl672zu0
	 0ZU+rLsuMBC9KTNaZztR6uCxIyo8T+DKKZHRTzWIHvZMmMorcD1TMR58O7wtpoCwnT3wM
	 2Eb7RqQPawtSAHfi/jSvQKuNandUPDGqWVhM+DMRwwpO36loVMIkWIq71S42Te2H2eZKK
	 c780zSq5UBwvrpNO78FTj3HJz5c84/QoyNbnIvaJGbDUH2Y+WqH/SXeoGZoOY7YOWTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MZ0M/Py/zCbjwudQxJbqAwOdo4EjrpJ/GBoNjPH1Uho=;
	b=htVtQYzHAS40hj9/R5ijAgCwR0nE4iwyfNANw5WxFFr/eUQnzVfZQJEoWt6IxDjTq13k
	 V/Hcbk3G8om0rZUzf0YQNzqvc4aFHfi9HZmFLQEqfSYif7L9HHMeicEMcPJjc3QJnQT0q
	 ZltanXhDOM5bR/LI9/7pdU0z8VIKP0srRcbnDRvfuJUxWOYw8iObSR3ako+LUEkG/qUma
	 Wu1Zutg85VzFFe1nWiL6sjX5IsbspIktxStBoPTyV98QN6ncP3rkp9xGFf0ADH4wd4Pmb
	 f4fpmC4BlfJD92mIUao20DitoBygznPc0rDwj3fqc2K0hu/XA/ozzKcWkSdr9c1IBng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062646;
	bh=MZ0M/Py/zCbjwudQxJbqAwOdo4EjrpJ/GBoNjPH1Uho=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ju+awS9fen2lLZU7ZCuvscCupRD0/g1NXyybQ/QCa5PZv8R2iCuA3KUVRYmA82Sw5
	 Js4lzp2nmgY5sBsOV4yZZFA837WK0NvkTEgSU1N+FQt63z6Ezq6M+d86LeJJv+Mgkb
	 IwAstTmYFU77Pdcljp11r6xn7IMceb75ljtTw8lLYLizajXs4gRCpg6YlKHu2mlseL
	 cPwf1LRGVjB3QWVItIojpD9Vgi7lAQcSRf6yaJDfsjlmkvdP4qQgyC8GunY1QK7xrH
	 nik3IXMAyvZaqsmYmiJuvwd84VfcEECMInJmplT+ak4YWxtNmSz0SvevxX3gL5nXu6
	 iALXTYnCUmG3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8133740BC1;
	Wed, 23 Dec 2026 21:50:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E737D2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E4C624011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YlmQfFl2DUsB for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DAB924008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Cq47pz29
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DAB924008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEHxpecmkTaPgUEIxQkVS; Wed, 23 Dec 2026 22:50:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062638; bh=Pq6ig3cDoa1PNKjZ53BuPIFTHyghA2dUpya70ivSEE0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Cq47pz29BPeY8zq0Ku3ZbYVlYSimjY/gL/9dt8vNzbPqizBRwjVrj6PefsAUt2Wou
 yk6cLYzoJ0jncfnf3UQZJIPkcuUbvXPvPMvnhKQd2HJWyhuyK/R82IdKilXDgq+GZi
 NfzhCy5KXN0x63+XlK2pwM6TrCc7QbBBBISllqA+SjpeU1JctTB+u+L7UZkGmWQKue
 8EfyMf0xxSfsJKQGQVWV2t4nItS5KIosyxcgoBOblGL7NDWPQXa0gp5OZhmm0ws1/Z
 k6EkFdRsdbzndob7N8DnbqFEx3zEBSCZNDxw81LYii97Bt0XDArexPGEbhIGlnr8jz
 J+zRPKi423YVw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?St=C3=A9phane?= Railhet <stephane.railhet@protonmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <L9QOtnlCmeGwiS2DoexbZsK53YSYAekc_YY_xVWZ1Pp2M3ftPxK54dpxIllyMqv3lcfjd9HxKMH3IHkWx23am2PNvUe5OxEWGW_2UctGYAw=@protonmail.com>
References: <L9QOtnlCmeGwiS2DoexbZsK53YSYAekc_YY_xVWZ1Pp2M3ftPxK54dpxIllyMqv3lcfjd9HxKMH3IHkWx23am2PNvUe5OxEWGW_2UctGYAw=@protonmail.com>
Message-ID: <179806263863.1821916.17383970661439410692@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFWv1ye94IuCjUE10Fn/QSKSrH+dJp44wJ0dNFEWnFlHDkXkRUNNclcHB3Xz0cCqhktslXnT3+qCBUsau3lybJo4/W4sKQSKQFgDF4NoV2mogywm/E1Y
 Rm+ZvY99nxpmFmnjmDbgEMnfS1Mt8w+p9orNtaARpfUZl2h8G3syhS1m2ATs5BuA+230k28ydLqBt++J/aGrkW/ZeFHQtmytazhmrLIReyLHjj5prbtIQR2A
 Q/vz7O1g1wzqfN9NUkLXDwk3IKOViHFx7WGxMo44PaGsFgZq1TAaF6I+xQlWEUGl
Subject: Re: [Buildroot] [PATCH] package/systemd-netlogd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3TDqXBoYW5lLAoKPiBTaWduZWQtb2ZmLWJ5OiBTdMOpcGhhbmUgUmFpbGhldCA8c3RlcGhh
bmUucmFpbGhldEBwcm90b25tYWlsLmNvbT4tLS0KClRoZSBzZXBhcmF0b3IgaXMgYXR0YWNoZWQg
dG8gdGhlIHNpZ24tb2ZmIGFuZCB0aGVyZSBhcmUgbm9uLWJyZWFraW5nCnNwYWNlcyBpbiB0aGUg
ZGlmZiBjb250ZXh0LiBnaXQgYXBwbHkgcmVwb3J0cyBhIGNvcnJ1cHQgcGF0Y2guIENvdWxkIHlv
dQpyZXNlbmQgd2l0aCBnaXQgZm9ybWF0LXBhdGNoIGFuZCBnaXQgc2VuZC1lbWFpbD8gSSByZWNv
bnN0cnVjdGVkIHRoZQpmaWxlcyBsb2NhbGx5IGFuZCBzeXN0ZW1kLW5ldGxvZ2QtcGF0Y2ggdGhl
biBwYXNzZWQgb24gbWFzdGVyLgoKPiArU1lTVEVNRF9ORVRMT0dEID0gR1BMLTIsIExHUEwtMi4x
Cj4gK1NZU1RFTURfTkVUTE9HRF9GSUxFUyA9IExJQ0VOU0UuR1BMMiBMSUNFTlNFLkxHUEwyLjEK
ClBsZWFzZSB1c2UgU1lTVEVNRF9ORVRMT0dEX0xJQ0VOU0UgYW5kIFNZU1RFTURfTkVUTE9HRF9M
SUNFTlNFX0ZJTEVTIHNvCmxlZ2FsLWluZm8gcGlja3MgdGhlc2UgdXAuIEZvciBleGFtcGxlLCBz
cmMvbmV0bG9nL25ldGxvZy1tYW5hZ2VyLmMgc2F5cwpMR1BMLTIuMS1vci1sYXRlci4gUGxlYXNl
IGNoZWNrIHdoaWNoIGxpY2Vuc2VzIGFwcGx5IHRvIHRoZSBpbnN0YWxsZWQKZmlsZXMgYW5kIGlu
Y2x1ZGUgVXBzdHJlYW0gYW5kIFNpZ25lZC1vZmYtYnkgaW4KMDAwMS1kaXNhYmxlLWRvYy1idWls
ZC5wYXRjaC4KCkJlc3QgcmVnYXJkcwpHaXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
