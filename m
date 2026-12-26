Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CB6606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RpM4ULjJ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WPCnyuhr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A761F809BB;
	Sat, 26 Dec 2026 20:58:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IuuTRk-FaC9l; Sat, 26 Dec 2026 20:58:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2F37780993
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798318698;
	b=gUIR9KE4jeMts22dHqR33Tmd63sOeEyk5fwfIKiYvxZ16BCyg3Dq4pLT0mhT9Z5B4NFa
	 DVd7zftOOXuHkqIb2/5P6TWp0FTFMPAs810ub+0dXlDjkQgw3Dn1L3oxkGL7hs0OiYlGz
	 Con/0hw7OcvHYQM9Ihtrrt90VUdZN7qNrS/mT/VWF/lo/6+jSPnTBVr42qq234EFnmadx
	 OKG+af3JvykqnSmZeGLiOB9N0Nacd70+V9naYCBq/991IZujSCHyUGNmwV8HggqyU+POy
	 9D6+/EPQL3pihP+xNXOfolP0bXYGFa5VK+IgtdxI/V2mlQXFx88RJ+aAQb6/c9uVlzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318698;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To:Sender;
	bh=MmUgfxgc6ENGbRwJd1TOnSHsYtRtE7S/Q3yHtLYnaI0=;
	b=eqfg68g+CFBFj1om7usMoT9Su8cvaMxtLUcfShrL3SpH2w0hFopVnLHpsA2mLHq0xd8u
	 9m5j4Dt7fZ8ohqMr2thdBi+i9UWiyUiQ4rE0UGRFcNV6UhGK7ugzILpP4Zno4X07k//z4
	 flGyu60umijtYMKOpekTxEBi3ovalGzpn7lKFrtXE24eRNowHfLFjHVqkPPIZ5sSQJMnx
	 38/Dc6K5CrEnXAbVjQbDGMGNtrJFHmuTd42tZqk9JZKiD11IdwLKpZuJNaD0rMoLYUtIC
	 9O/xsCZlEnZ0f32emQ2ADJswYb2+jYjRg15ShVnDO3bK0R4qHwKB3zC5p0M1Qe0KwwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798318698;
	bh=MmUgfxgc6ENGbRwJd1TOnSHsYtRtE7S/Q3yHtLYnaI0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RpM4ULjJZVgqfOVS1pDLmdMi4QSK+0+RucKeW1Ufz78XQl+HYEqSVxzbQt7deEr/N
	 IXR9IbK3YEgXK/2l88r8PpvnPRIYqMf6HiQqBM2SacqtOdtZDXRLuso9xuIDauPELN
	 8xL3kFM3lRBwU2JS1UgfvIvqYs06ynU+/Ftt+p7RYRhvwyJ2MvtNBIqcMOm9oHUZUL
	 GKWaz67jcWSkp5r7Far1G0f3QRYOZMrrzVrp9MYkt2tM/XXPh9GEHF+c6/swegwkao
	 ZpXP0/9kz8epq/PLwjysWBa0TUBQx8E2hIrQIkmNu6v0gNq41MG+IJVYyKtawt5jGU
	 EDii8IS4xArhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F37780993;
	Sat, 26 Dec 2026 20:58:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E279D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8810605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mAlLqnoZll7q for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:58:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B2ABB605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.148
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.148;
 helo=smtpdh19-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=WPCnyuhr
Received: from smtpdh19-1.aruba.it (smtpdh19-1.aruba.it [62.149.155.148])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B2ABB605D2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:58:13 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hYqBxIJI0bYILhYqBxi6cH; Sat, 26 Dec 2026 21:58:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798318691; bh=7tMYsmCj7MTtza4gai3/ha+nUIT6DCPuF0ABychjDkE=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=WPCnyuhrDty7Eln0Owy6MzTBdfVZxf7Gbsn4J7wRJ3EXBIxnUw1onTs1Spb7v3vwT
 tcJIoKLcl5BnsH9VzYpUy6rTbgzeH2SlgZbHptaIkJc6yZJQO5Puj7CKV9VHIkUWAI
 PFK22o+x/RL9K5GdF1l1k9oYkeMwbI04+GI2cWQ//IK/X64uwHtUVqraKvipPAUubj
 p9hqdKRt+XrPTIJqVIgkv1v9xEk/OHRk8K7XdviYwSGhg6IcHUsa1yHkN7fXTOoEOI
 GJ5kL59Nd1OrSsJX4d2nuGxPFKvoj6ZT8akxMqwrqvpX2AxqZwUCLB/S/B5jUOBsBW
 SF2OWRoLPuspg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angel Ivan Castell Rovira <al004140@gmail.com>
Cc: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 21:58:11 +0100
Message-ID: <179831869131.3185573.4306637482082636885@benettiengineering.com>
In-Reply-To: <179812107383.3799525.5138375922486751043@benettiengineering.com>
References: <DU2PR05MB10812CD5D89A78E79B0034402A33D2@DU2PR05MB10812.eurprd05.prod.outlook.com>
 <179812107383.3799525.5138375922486751043@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============3332197164044601017=="
X-CMAE-Envelope: MS4xfFwcOjGRs6QccT8AU9nkACnYNJJOMQp2XgA/tRy1tG/UV9AQSHFR49WJGExYB75+ejV4eSPbFz2E351Vs2eHFLyAa8rejOvOi0Qx7DdfjRCrKCUD6Do1
 bJTM7CMPxHROlRwkdbslpVLZ2PQC3eyCyUbpEMXNNtVhps14aprbF0OxdGhMFiGnmkIAQQO+NYKsJA+ugHm5uOO47YqVENs9czw+Tg2t8C4ZBcMFTL/TXrVG
 CTpyoqNdFOue4fYhum94GUO0PsfI09GVomRnZAc2m4Q=
Subject: Re: [Buildroot] Activate http auth digest as nginx external module
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BASE64_LENGTH_79_INF,
	BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3332197164044601017==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Ivan,

I forgot the DEVELOPERS entry, which every new package needs. The
attached patch adds it:

    N:	Angel Ivan Castell Rovira <al004140@gmail.com>
    F:	package/nginx-http-auth-digest/

It means you get mailed about patches and build failures for this
package. Are you fine with that, and is this the right address?

Best regards
Giulio

--===============3332197164044601017==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="421-nginx-v3.patch"
MIME-Version: 1.0

RnJvbSBiNzBiZGJhNDQ3MmJjMjc2OWMwZTZlZjY0MDA0ZjA2MDUwYzUxODY1IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBBbmdlbCBJdmFuIENhc3RlbGwgUm92aXJhIDxhbDAwNDE0MEBnbWFpbC5jb20+CkRhdGU6IFR1ZSwgMTAgRGVjIDIwMjQgMTU6
MDg6MTUgKzAxMDAKU3ViamVjdDogW1BBVENIXSBwYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3Q6IG5ldyBwYWNrYWdlCgpBbGxvdyBuZ2lueCB0byBzZXJ2ZSBsb2NhdGlvbnMgdXNpbmcgSFRUUCBEaWdlc3QgYXV0aGVudGljYXRpb24uCkJ1aWxkIHRoZSBl
eHRlcm5hbCBtb2R1bGUgaW50byBuZ2lueCB3aGVuIHNlbGVjdGVkLgoKU2lnbmVkLW9mZi1ieTogQW5nZWwgSXZhbiBDYXN0ZWxsIFJvdmlyYSA8YWwwMDQxNDBAZ21haWwuY29tPgpbR2l1bGlvOiByZWJhc2UgdGhlIG1lbnUgZW50cnksIGZpeCBLY29uZmlnIHdo
aXRlc3BhY2UsIGFkZCBoYXNoZXMsCiB1c2UgdGhlIHBhY2thZ2UgZGlyZWN0b3J5IGZvciAtLWFkZC1tb2R1bGUgYW5kIGFkZCBhIERFVkVMT1BFUlMgZW50cnldClNpZ25lZC1vZmYtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5n
aW5lZXJpbmcuY29tPgotLS0KIERFVkVMT1BFUlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMyArKysKIHBhY2thZ2UvQ29uZmlnLmluICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMSArCiBwYWNrYWdlL25naW54LWh0dHAt
YXV0aC1kaWdlc3QvQ29uZmlnLmluICAgICAgIHwgMTggKysrKysrKysrKysrKysrKysrCiAuLi4vbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5oYXNoICAgICAgICAgICAgICAgIHwgIDMgKysrCiAuLi4vbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tayAgICAgICAgICAg
ICAgICAgIHwgMTQgKysrKysrKysrKysrKysKIHBhY2thZ2UvbmdpbngvbmdpbngubWsgICAgICAgICAgICAgICAgICAgICAgICAgfCAgNSArKysrKwogNiBmaWxlcyBjaGFuZ2VkLCA0NCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGFja2FnZS9u
Z2lueC1odHRwLWF1dGgtZGlnZXN0L0NvbmZpZy5pbgogY3JlYXRlIG1vZGUgMTAwNjQ0IHBhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lmhhc2gKIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYWNrYWdlL25naW54LWh0dHAt
YXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tawoKZGlmZiAtLWdpdCBhL0RFVkVMT1BFUlMgYi9ERVZFTE9QRVJTCmluZGV4IGZiMjNkZDYzNmEuLjc0NzkwNjM4NzQgMTAwNjQ0Ci0tLSBhL0RFVkVMT1BFUlMKKysrIGIvREVWRUxPUEVSUwpAQCAt
MjIxLDYgKzIyMSw5IEBAIEY6CXBhY2thZ2UvenN0ZC8KIE46CUFuZHJleSBZdXJvdnNreSA8eXVyb3Zza3lAZ21haWwuY29tPgogRjoJcGFja2FnZS9yYXVjLwogCitOOglBbmdlbCBJdmFuIENhc3RlbGwgUm92aXJhIDxhbDAwNDE0MEBnbWFpbC5jb20+CitGOglw
YWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvCisKIE46CUFuZ2VsbyBDb21wYWdudWNjaSA8YW5nZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4KIEY6CWJvYXJkL2FjbWVzeXN0ZW1zLwogRjoJYm9hcmQvZnJpZW5kbHlhcm0vbmFub3BpLW5lby1haXIvCmRp
ZmYgLS1naXQgYS9wYWNrYWdlL0NvbmZpZy5pbiBiL3BhY2thZ2UvQ29uZmlnLmluCmluZGV4IDNlNTllNGRmOTAuLmQ4NjJiZWRkNTcgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvQ29uZmlnLmluCisrKyBiL3BhY2thZ2UvQ29uZmlnLmluCkBAIC0yNjAxLDYgKzI2MDEs
NyBAQCBlbmRtZW51CiBpZiBCUjJfUEFDS0FHRV9OR0lOWAogbWVudSAiRXh0ZXJuYWwgbmdpbnggbW9kdWxlcyIKIAlzb3VyY2UgInBhY2thZ2UvbmdpbngtZGF2LWV4dC9Db25maWcuaW4iCisJc291cmNlICJwYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3Qv
Q29uZmlnLmluIgogCXNvdXJjZSAicGFja2FnZS9uZ2lueC1tb2RzZWN1cml0eS9Db25maWcuaW4iCiAJc291cmNlICJwYWNrYWdlL25naW54LW5heHNpL0NvbmZpZy5pbiIKIAlzb3VyY2UgInBhY2thZ2UvbmdpbngtdXBsb2FkL0NvbmZpZy5pbiIKZGlmZiAtLWdp
dCBhL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9Db25maWcuaW4gYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvQ29uZmlnLmluCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLjg0YjZiM2E3ZjgKLS0tIC9kZXYvbnVs
bAorKysgYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvQ29uZmlnLmluCkBAIC0wLDAgKzEsMTggQEAKK2NvbmZpZyBCUjJfUEFDS0FHRV9OR0lOWF9IVFRQX0FVVEhfRElHRVNUX01PRFVMRQorCWJvb2wgIm5naW54LWh0dHAtYXV0aC1kaWdlc3QtbW9k
dWxlIgorCWRlcGVuZHMgb24gQlIyX1BBQ0tBR0VfTkdJTlhfSFRUUAorCWhlbHAKKwkgIE5naW54IERpZ2VzdCBBdXRoZW50aWNhdGlvbiBtb2R1bGUKKworCSAgVGhlIG5neF9odHRwX2F1dGhfZGlnZXN0IG1vZHVsZSBzdXBwbGVtZW50cyBOZ2lueCdzIGJ1aWx0
LWluCisJICBCYXNpYyBBdXRoZW50aWNhdGlvbiBtb2R1bGUgYnkgcHJvdmlkaW5nIHN1cHBvcnQgZm9yIFJGQyAyNjE3CisJICBEaWdlc3QgQXV0aGVudGljYXRpb24uIFRoZSBtb2R1bGUgaXMgY3VycmVudGx5IGZ1bmN0aW9uYWwgYnV0CisJICBoYXMgb25seSBi
ZWVuIHRlc3RlZCBhbmQgcmV2aWV3ZWQgYnkgaXRzIGF1dGhvci4gQW5kIGdpdmVuCisJICB0aGF0IHRoaXMgaXMgc2VjdXJpdHkgY29kZSwgb25lIHNldCBvZiBleWVzIGlzIGFsbW9zdAorCSAgY2VydGFpbmx5IGluc3VmZmljaWVudCB0byBndWFyYW50ZWUgdGhh
dCBpdCdzIDEwMCUgY29ycmVjdC4KKwkgIFVudGlsIGEgZmV3IGJ1ZyByZXBvcnRzIGNvbWUgaW4gYW5kIHNvbWUgb2YgdGhlIHVua25vd24KKwkgIHVua25vd25zIGluIHRoZSBjb2RlIGFyZSBmbHVzaGVkIG91dCwgY29uc2lkZXIgdGhpcyBtb2R1bGUKKwkgIGFu
IGFscGhhIGFuZCB0cmVhdCBpdCB3aXRoIHRoZSBhcHByb3ByaWF0ZSBhbW91bnQgb2YKKwkgIHNrZXB0aWNpc20uCisKKwkgIGh0dHBzOi8vZ2l0aHViLmNvbS9zYW1pemRhdGNvL25naW54LWh0dHAtYXV0aC1kaWdlc3QKZGlmZiAtLWdpdCBhL3BhY2thZ2Uvbmdp
bngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lmhhc2ggYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5oYXNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLjQy
NjY5Mjg3ZjgKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5oYXNoCkBAIC0wLDAgKzEsMyBAQAorIyBMb2NhbGx5IGNvbXB1dGVkCitzaGEyNTYgIGJmZmMzMmJkYjA5ZjdlZDQy
N2QxMmYzOWFjMzU1MGJjYjg1MWZkZjAxYTE0YWM4MzcwY2Y1NzE1ZGQ0ZjEzNDUgIG5naW54LWh0dHAtYXV0aC1kaWdlc3QtNWEyY2FlNDgxMmQ4YTFiYTVmODNkZmJjYjhkMDQzZDA1YzhlNmY5Ny1naXQ0LnRhci5negorc2hhMjU2ICA1YmMwNGIyZTZkMDU1NTQ3
NWI1YmY2NjIwMGMwNGQ3MGRhOWYwZDkwYTg5MmZjN2Y5YjgzYmViNjM3MzM2OGZiICBMSUNFTlNFCmRpZmYgLS1naXQgYS9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tayBiL3BhY2thZ2UvbmdpbngtaHR0cC1h
dXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lm1rCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLjBkNGFjMmIyMzkKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1h
dXRoLWRpZ2VzdC5tawpAQCAtMCwwICsxLDE0IEBACisjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIworIworIyBuZ2lueC1odHRwLWF1dGgtZGlnZXN0CisjCisjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIworCitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX1ZFUlNJT04gPSA1YTJjYWU0ODEyZDhhMWJhNWY4M2RmYmNiOGQwNDNkMDVjOGU2
Zjk3CitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX1NJVEUgPSBodHRwczovL2dpdGh1Yi5jb20vc2FtaXpkYXRjby9uZ2lueC1odHRwLWF1dGgtZGlnZXN0CitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX1NJVEVfTUVUSE9EID0gZ2l0CisKK05HSU5YX0hUVFBfQVVUSF9E
SUdFU1RfTElDRU5TRSA9IEJTRC0yLUNsYXVzZQorTkdJTlhfSFRUUF9BVVRIX0RJR0VTVF9MSUNFTlNFX0ZJTEVTID0gTElDRU5TRQorCiskKGV2YWwgJChnZW5lcmljLXBhY2thZ2UpKQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9uZ2lueC9uZ2lueC5tayBiL3BhY2th
Z2UvbmdpbngvbmdpbngubWsKaW5kZXggZTg1MWJjNDhmNi4uODE2ZDBiNWVhZSAxMDA2NDQKLS0tIGEvcGFja2FnZS9uZ2lueC9uZ2lueC5taworKysgYi9wYWNrYWdlL25naW54L25naW54Lm1rCkBAIC0yNjcsNiArMjY3LDExIEBAIE5HSU5YX0NPTkZfT1BUUyAr
PSBcCiBlbmRpZiAjIEJSMl9QQUNLQUdFX05HSU5YX1NUUkVBTQogCiAjIGV4dGVybmFsIG1vZHVsZXMKK2lmZXEgKCQoQlIyX1BBQ0tBR0VfTkdJTlhfSFRUUF9BVVRIX0RJR0VTVF9NT0RVTEUpLHkpCitOR0lOWF9DT05GX09QVFMgKz0gLS1hZGQtbW9kdWxlPSQo
TkdJTlhfSFRUUF9BVVRIX0RJR0VTVF9ESVIpCitOR0lOWF9ERVBFTkRFTkNJRVMgKz0gbmdpbngtaHR0cC1hdXRoLWRpZ2VzdAorZW5kaWYKKwogaWZlcSAoJChCUjJfUEFDS0FHRV9OR0lOWF9VUExPQUQpLHkpCiBOR0lOWF9DT05GX09QVFMgKz0gJChhZGRwcmVm
aXggLS1hZGQtbW9kdWxlPSwkKE5HSU5YX1VQTE9BRF9ESVIpKQogTkdJTlhfREVQRU5ERU5DSUVTICs9IG5naW54LXVwbG9hZAotLSAKMi40Ny4zCgo=

--===============3332197164044601017==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3332197164044601017==--
