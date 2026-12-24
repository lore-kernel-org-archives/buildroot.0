Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173E3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HvD316qD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=a7+NwVE6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EACCD60833;
	Thu, 24 Dec 2026 14:04:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L5hKPmgKIa_2; Thu, 24 Dec 2026 14:04:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C5F8C6084A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121084;
	b=TrTGAcdNN96WzTTdDJDq+gVvlxIw25h8cW+pXqLa0hqs1uWWIox1Du7mUfaq/vRkyAu4
	 sgM9BHpUEDQLw4m5r8JSlxZT2DbbVTZsTPFK15ioggdo+6tOOUfrriTFxQveeR84DFBt2
	 UF6XxxzJwlUN/Lz5CWc4OVuysW0g9ZR9+dzgURh2xTL8xc4D9tWJqhZtOhz+BHP/DCtMt
	 WXl41fC6V8CulxyY9dYa3M+YkAlVOMSs+5N7h9daDjn51pm7FlSPL5fGutPcLhUJi0IZ9
	 WWej5xYjij6TErqZzh8yLe0J1R8ihmRFnx1hiMlUvjlcU0PGiHAW8T/V2ELtUT/fgTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To:Sender;
	bh=dCacuo4cGkShM+lgXsg4/vq4FXSRwLxiOIBjzRSFjF0=;
	b=D4kkIYtxzSNd1Dypch9sN78w/0cndX0cx5UvoynwMN31J63HJrHYpUgEPrC9VMOQEX5z
	 R8z60Ysa5xIQm52QadwQg+2KXlFvWelLd8NHc0R+0HpvxsjhY2wjZ3Mby2MNCFVtaYN0p
	 iKjWBi13jC8lIj027l2K1tPSwuKKYTTQigryAuyWJrrSWZ0hKChP90o+8bSUs3gfM6RlI
	 6Lht9vAPp2QtAr1cOhIVxKnD4/N2rZemP5tKifT1dotWnLBuBr+4w38FUTxTDW5O7b4ON
	 qcKwiHjGWuFv/hUb7Q41l5Fby7IwmJZ0Sp3+6DN5EttxpIrAyfjKjsrG7vN3nsFvhow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121084;
	bh=dCacuo4cGkShM+lgXsg4/vq4FXSRwLxiOIBjzRSFjF0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HvD316qDZx8KVHojvWfedlP12w70nWw96hSVPapnG8OEU+bRi3ovREGfDlFtr2zUl
	 lZs4bPFYegsje2aWAF0gZYxBn7V4HR86sEOPHi7dHcZY2yjNVoZoCh10pl9OpgG/90
	 FJSAoNLWL+8/eU25TkJeuQeLBrPFtDA7az+0n3SpvdPvhgJHTBDVeSTmEQcIG5ZSwd
	 EyoFxdIZH8rnhCM6ETVBUPjdrYKQxMEWqw4ZVKVOAEAs+njNiciLQu96QJKImbCDzn
	 2lsLVyJvDaEG8SKlmnxSES4tdpOT1QOZqaKQftrDKYPllNhTvthGdrKI3obzMkxzP5
	 kLfuetW2P9i9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5F8C6084A;
	Thu, 24 Dec 2026 14:04:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B0843A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 50E7C80FB3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qBQcR9zL4Knx for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E1F1E80DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=a7+NwVE6
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E1F1E80DAC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:35 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQnxOoxciOfWgjQnxA8fd; Thu, 24 Dec 2026 15:04:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121073; bh=zPL5ByYT0orKowOFFgEtdejh5DaC9OQjsH1tlR/q7k0=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=a7+NwVE6rTsEJfra+v9EoUg8d35MOt1K6UC3Gu987YhI2x1ev7eVRT3Ntsa6t56IT
 CinY3qnTuaErll0Q8V3Hl0OiZl6+1S8A6sL4y0dsXVxhaxaEhudTKewIL10O5O7HEB
 Wm46I7xw+uHDmIQZ6lwRKCHlJoKR6kEQSZb9Ui46aha/4+AFQxCkdr62Xfq4PO3W2p
 0M1wxQyi8b8OdouFs4fFUx8I4S+AnyOZ7qmTGqZEJauP96aih5U1wK2NAmFnlWTbfE
 o8D2vVBrtGjq/TK68ZdJDr9NkzGdOA5T8k8SBluPAE6oWBpgF0FKANUmt3P5P1FA0m
 ejBmgtwyzIU5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ivan Castell <icastell@circontrol.com>
Cc: buildroot@buildroot.org
In-Reply-To: <DU2PR05MB10812CD5D89A78E79B0034402A33D2@DU2PR05MB10812.eurprd05.prod.outlook.com>
References: <DU2PR05MB10812CD5D89A78E79B0034402A33D2@DU2PR05MB10812.eurprd05.prod.outlook.com>
Message-ID: <179812107383.3799525.5138375922486751043@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============3615932472546093115=="
X-CMAE-Envelope: MS4xfAB6br2dC3cLcWScVkqi3Pwy8vYTfly9c5AjodwmbejkgYv70HexQ1zOOYwcVkip1aC474pzU1u1gOJSq9HzkLVxIQBOeo5M8V8lvv2CdTWywOZZwK62
 EI4Er785VCPWgjl5uel3q9WoTPg8GwuaS70L2KsVYDF3Bs0tWu5w6gD2mLRKZ09gOP1vk9OibsUQfZlbApBSEvMCJY31hxt8WiExC4RrwBsL9bbca4zhsCSu
 +ID3rupWDE5ZruMu3Q6VjjW45BhQ5T7PJylXkZW0Jh0=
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

--===============3615932472546093115==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi Ivan,

> +config BR2_PACKAGE_NGINX_HTTP_AUTH_DIGEST_MODULE
> +     bool "nginx-http-auth-digest-module"
> +        default n
> +     depends on BR2_PACKAGE_NGINX_HTTP

After rebasing the menu entry I got a syntax error from olddefconfig.
The leading whitespace contains U+2002 spaces. I replaced those with
tabs and removed the redundant default n in the attached update.

> +NGINX_HTTP_AUTH_DIGEST_LICENSE_FILES = LICENSE

I added hashes for the git archive and LICENSE. The module's legal-info
target and check-package passed.

> +NGINX_CONF_OPTS += --add-module=$(BUILD_DIR)/nginx-http-auth-digest-$(NGINX_HTTP_AUTH_DIGEST_VERSION)

I used the package directory directly.

    NGINX_CONF_OPTS += --add-module=$(NGINX_HTTP_AUTH_DIGEST_DIR)

I built nginx 1.30.8 on x86-64 glibc and ran the target binary with
nginx -t on a configuration containing auth_digest. It accepted the
directive. This checks integration only. I did not test authentication
behavior.

Best regards
Giulio

--===============3615932472546093115==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="421-nginx-rebased.patch"
MIME-Version: 1.0

RnJvbTogQW5nZWwgSXZhbiBDYXN0ZWxsIFJvdmlyYSA8YWwwMDQxNDBAZ21haWwuY29tPgpEYXRlOiBUdWUsIDEwIERlYyAyMDI0IDE1OjA4OjE1ICswMTAwClN1YmplY3Q6IFtQQVRDSF0gcGFja2FnZS9uZ2lueC1odHRwLWF1dGgtZGlnZXN0OiBuZXcgcGFja2FnZQoKQWxsb3cgbmdpbnggdG8gc2VydmUgbG9jYXRpb25zIHVzaW5nIEhUVFAgRGlnZXN0IGF1dGhlbnRpY2F0aW9uLgpCdWlsZCB0aGUgZXh0ZXJuYWwgbW9kdWxlIGludG8gbmdpbnggd2hlbiBzZWxlY3RlZC4KClNpZ25lZC1vZmYtYnk6IEFuZ2VsIEl2YW4gQ2FzdGVsbCBSb3ZpcmEgPGFsMDA0MTQwQGdtYWlsLmNvbT4KW0dpdWxpbzogcmViYXNlIHRoZSBtZW51IGVudHJ5LCBmaXggS2NvbmZpZyB3aGl0ZXNwYWNlLCBhZGQgaGFzaGVzCiBhbmQgdXNlIHRoZSBwYWNrYWdlIGRpcmVjdG9yeSBmb3IgLS1hZGQtbW9kdWxlXQpTaWduZWQtb2ZmLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4KLS0tCmRpZmYgLS1naXQgYS9wYWNrYWdlL0NvbmZpZy5pbiBiL3BhY2thZ2UvQ29uZmlnLmluCmluZGV4IDA0Nzc0NzQ4NjUuLmI5Nzg0MTI1NmQgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvQ29uZmlnLmluCisrKyBiL3BhY2thZ2UvQ29uZmlnLmluCkBAIC0yNTk1LDYgKzI1OTUsNyBAQCBlbmRtZW51CiBpZiBCUjJfUEFDS0FHRV9OR0lOWAogbWVudSAiRXh0ZXJuYWwgbmdpbnggbW9kdWxlcyIKIAlzb3Vy
Y2UgInBhY2thZ2UvbmdpbngtZGF2LWV4dC9Db25maWcuaW4iCisJc291cmNlICJwYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvQ29uZmlnLmluIgogCXNvdXJjZSAicGFja2FnZS9uZ2lueC1tb2RzZWN1cml0eS9Db25maWcuaW4iCiAJc291cmNlICJwYWNrYWdlL25naW54LW5heHNpL0NvbmZpZy5pbiIKIAlzb3VyY2UgInBhY2thZ2UvbmdpbngtdXBsb2FkL0NvbmZpZy5pbiIKZGlmZiAtLWdpdCBhL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9Db25maWcuaW4gYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvQ29uZmlnLmluCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLjg0YjZiM2E3ZjgKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvQ29uZmlnLmluCkBAIC0wLDAgKzEsMTggQEAKK2NvbmZpZyBCUjJfUEFDS0FHRV9OR0lOWF9IVFRQX0FVVEhfRElHRVNUX01PRFVMRQorCWJvb2wgIm5naW54LWh0dHAtYXV0aC1kaWdlc3QtbW9kdWxlIgorCWRlcGVuZHMgb24gQlIyX1BBQ0tBR0VfTkdJTlhfSFRUUAorCWhlbHAKKwkgIE5naW54IERpZ2VzdCBBdXRoZW50aWNhdGlvbiBtb2R1bGUKKworCSAgVGhlIG5neF9odHRwX2F1dGhfZGlnZXN0IG1vZHVsZSBzdXBwbGVtZW50cyBOZ2lueCdzIGJ1aWx0LWluCisJICBCYXNpYyBBdXRoZW50aWNhdGlvbiBtb2R1bGUgYnkgcHJvdmlkaW5nIHN1cHBvcnQgZm9yIFJGQyAyNjE3
CisJICBEaWdlc3QgQXV0aGVudGljYXRpb24uIFRoZSBtb2R1bGUgaXMgY3VycmVudGx5IGZ1bmN0aW9uYWwgYnV0CisJICBoYXMgb25seSBiZWVuIHRlc3RlZCBhbmQgcmV2aWV3ZWQgYnkgaXRzIGF1dGhvci4gQW5kIGdpdmVuCisJICB0aGF0IHRoaXMgaXMgc2VjdXJpdHkgY29kZSwgb25lIHNldCBvZiBleWVzIGlzIGFsbW9zdAorCSAgY2VydGFpbmx5IGluc3VmZmljaWVudCB0byBndWFyYW50ZWUgdGhhdCBpdCdzIDEwMCUgY29ycmVjdC4KKwkgIFVudGlsIGEgZmV3IGJ1ZyByZXBvcnRzIGNvbWUgaW4gYW5kIHNvbWUgb2YgdGhlIHVua25vd24KKwkgIHVua25vd25zIGluIHRoZSBjb2RlIGFyZSBmbHVzaGVkIG91dCwgY29uc2lkZXIgdGhpcyBtb2R1bGUKKwkgIGFuIGFscGhhIGFuZCB0cmVhdCBpdCB3aXRoIHRoZSBhcHByb3ByaWF0ZSBhbW91bnQgb2YKKwkgIHNrZXB0aWNpc20uCisKKwkgIGh0dHBzOi8vZ2l0aHViLmNvbS9zYW1pemRhdGNvL25naW54LWh0dHAtYXV0aC1kaWdlc3QKZGlmZiAtLWdpdCBhL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lmhhc2ggYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5oYXNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLjQyNjY5Mjg3ZjgKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3Qvbmdpbngt
aHR0cC1hdXRoLWRpZ2VzdC5oYXNoCkBAIC0wLDAgKzEsMyBAQAorIyBMb2NhbGx5IGNvbXB1dGVkCitzaGEyNTYgIGJmZmMzMmJkYjA5ZjdlZDQyN2QxMmYzOWFjMzU1MGJjYjg1MWZkZjAxYTE0YWM4MzcwY2Y1NzE1ZGQ0ZjEzNDUgIG5naW54LWh0dHAtYXV0aC1kaWdlc3QtNWEyY2FlNDgxMmQ4YTFiYTVmODNkZmJjYjhkMDQzZDA1YzhlNmY5Ny1naXQ0LnRhci5negorc2hhMjU2ICA1YmMwNGIyZTZkMDU1NTQ3NWI1YmY2NjIwMGMwNGQ3MGRhOWYwZDkwYTg5MmZjN2Y5YjgzYmViNjM3MzM2OGZiICBMSUNFTlNFCmRpZmYgLS1naXQgYS9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tayBiL3BhY2thZ2UvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC9uZ2lueC1odHRwLWF1dGgtZGlnZXN0Lm1rCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAuLjBkNGFjMmIyMzkKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNrYWdlL25naW54LWh0dHAtYXV0aC1kaWdlc3QvbmdpbngtaHR0cC1hdXRoLWRpZ2VzdC5tawpAQCAtMCwwICsxLDE0IEBACisjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIworIworIyBuZ2lueC1odHRwLWF1dGgtZGlnZXN0CisjCisjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIworCitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX1ZFUlNJT04gPSA1YTJjYWU0ODEyZDhhMWJhNWY4M2RmYmNiOGQwNDNkMDVjOGU2Zjk3CitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX1NJVEUgPSBodHRwczovL2dpdGh1Yi5jb20vc2FtaXpkYXRjby9uZ2lueC1odHRwLWF1dGgtZGlnZXN0CitOR0lOWF9IVFRQX0FVVEhfRElHRVNUX1NJVEVfTUVUSE9EID0gZ2l0CisKK05HSU5YX0hUVFBfQVVUSF9ESUdFU1RfTElDRU5TRSA9IEJTRC0yLUNsYXVzZQorTkdJTlhfSFRUUF9BVVRIX0RJR0VTVF9MSUNFTlNFX0ZJTEVTID0gTElDRU5TRQorCiskKGV2YWwgJChnZW5lcmljLXBhY2thZ2UpKQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9uZ2lueC9uZ2lueC5tayBiL3BhY2thZ2UvbmdpbngvbmdpbngubWsKaW5kZXggZTg1MWJjNDhmNi4uODE2ZDBiNWVhZSAxMDA2NDQKLS0tIGEvcGFja2FnZS9uZ2lueC9uZ2lueC5taworKysgYi9wYWNrYWdlL25naW54L25naW54Lm1rCkBAIC0yNjcsNiArMjY3LDExIEBAIE5HSU5YX0NPTkZfT1BUUyArPSBcCiBlbmRpZiAjIEJSMl9QQUNLQUdFX05HSU5YX1NUUkVBTQogCiAjIGV4dGVybmFsIG1vZHVsZXMKK2lmZXEgKCQoQlIyX1BBQ0tBR0VfTkdJTlhfSFRUUF9BVVRIX0RJR0VTVF9NT0RVTEUpLHkpCitOR0lOWF9DT05GX09QVFMgKz0gLS1hZGQtbW9kdWxlPSQoTkdJTlhfSFRUUF9BVVRIX0RJR0VTVF9ESVIpCitOR0lOWF9ERVBFTkRFTkNJRVMgKz0gbmdpbngtaHR0
cC1hdXRoLWRpZ2VzdAorZW5kaWYKKwogaWZlcSAoJChCUjJfUEFDS0FHRV9OR0lOWF9VUExPQUQpLHkpCiBOR0lOWF9DT05GX09QVFMgKz0gJChhZGRwcmVmaXggLS1hZGQtbW9kdWxlPSwkKE5HSU5YX1VQTE9BRF9ESVIpKQogTkdJTlhfREVQRU5ERU5DSUVTICs9IG5naW54LXVwbG9hZAo=

--===============3615932472546093115==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3615932472546093115==--
