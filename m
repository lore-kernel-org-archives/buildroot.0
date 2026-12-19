Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFBA606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tCvfKczr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UxaZWtfc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95D0A40CBC;
	Sat, 19 Dec 2026 10:26:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VT53v-sONQRp; Sat, 19 Dec 2026 10:26:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C3BF40D64
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675992;
	b=NCin4cB9zeiLBp75QkHwo1xNnzLTGenHJn5MpUzR3vNGL4s6IvwlwhVhVtUWKQ1LY8oK
	 zjJYcfjGxoHQ9lHuUlSq87NJOepnqxgUYPtfn6BWcLqpDGXQZEKXdTswq45Byxp1pUtx3
	 gUmJmRANj97QunuLw2qkj1qUBGw+KTBT6qXZy374w5Q5Z7faLIZVgugD23BlJkNQP9H63
	 Fha9UXULiN1cz29MmOHnQxadwFPS7IpHrXfL8qJEc+SDLfLuKv6eChTbB61xzM/v18zWT
	 PHm2r1oCqHU1mpOFzJI4b8T7rrjlC+jlRXHmFOyP3o7tstUetv2gZue8ssfXEMue4hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Kq3RN2BMBYqhondBPWKByKMlG7PR6teJkt35NYAZyfQ=;
	b=NymTC8oTteZgJxVLoHWyT28fUff/Ib0xXwtuQoYEg3BaBgXzTbVW58fzeMHQedhZt/kO
	 mplZ+sZiCjSMNU3mVebgautfkKnRdrbkdQmNr3OtHXVD6imcHPF/BoER08E9uWk0bPGTN
	 mMneTyjDduAIy1ZmDloZOroQuZat/u/52HW7eUWP67iaQz9pB/VSTZM2dr5LAe1uFIy2T
	 vOv9RC1rPtPADwoSM+8Iwf31ow+6VZQvZc/zHtlaPFUVareYlrhN2wseX1OUDo1so1ogL
	 sEU8zPp27D57OEAqBrn3O+af5yqbHMNS1nt23TceBj7xydnQCgUkO6+Khlp+cSJkhQQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UxaZWtfc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675992;
	bh=Kq3RN2BMBYqhondBPWKByKMlG7PR6teJkt35NYAZyfQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tCvfKczr86HYFxOqTVlh2Npsf3ItQuReHeT3Fu22kbWs1bkHDMsTyyQ9cSmR9YrGN
	 CP7Jf5pxBUJ7cwLhuJAq5QbLSgujNknH7DHG99WutFk4R9eXG0uRVnCQpBCeAQEpWi
	 PoI9uCPYOXKKKRFZ6P1F418o/+xxBgsbYbrFADH7XZpEwBOPVeAhu4txszhuIatmkE
	 LoY2JWMQ1Sp4F1SB+y47opZs5mA8450baBQRpcpl10acTnfogqYLME8ZiRricOf1ZD
	 0MA/v1Au+OsKZL1cAM7wR4JB1lBP91Tj37by4tRJaJlpzh0GXQFPSnZiMrINiKuYW/
	 Ks0FPQY9U1F7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C3BF40D64;
	Sat, 19 Dec 2026 10:26:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F3091A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3034441103
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zUYUgEDJm0Ny for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CDF90411D3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UxaZWtfc
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CDF90411D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ere1xsf9RW4Wdere1xMryi; Sat, 19 Dec 2026 11:26:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675989; bh=RERVEKuEuLzehD5R0ZU7T44hS7kG70DNHUr1v9kNtig=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UxaZWtfcBq07Lgls1M3aFnpR1rajhTZv9Qvb2kzIpyfSXezjvFdZzXiHed2jXrHpU
 oj4A/KNHoaYUTS8SsNWQdtt2bApz9DZRvPEawHPmNfkJXzMyb/3ctLYYZAS3IL6fJS
 vmEzY7SwfrFE8CJepV8xDYfUIlehXPhxCf/sp0lNXYScP/Wpcql+/Fz8OUna46zhul
 D5zBIbp7k/ziDlHJCCyOqj1cPt260avsg9oBuqknCY/gVfHYeiVrKh/7sq+HWqalMi
 w6KQrauGERviW87rYHVZL3E5bSo4Ad1asHL9zEegvOHDFQqSK6D370+So8q54XN+yo
 iVDbP/q5c8Gkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ignacy =?utf-8?q?Gaw=C4=99dzki?= <ignacy.gawedzki@green-communications.fr>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 19 Dec 2026 11:26:29 +0100
Message-ID: <20261219102629.365644-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <xxphlblukou5lkvmaskvh5ojthysbluh7shjhw6fyjd4csqnna@oyjufu7hs4wm>
References: <xxphlblukou5lkvmaskvh5ojthysbluh7shjhw6fyjd4csqnna@oyjufu7hs4wm>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfF4H1yY0GEyRtJhZtRa/Pn9bPTEXPLL1nwEIO04HHd4t2QKjdkweBDnReijiDKYtMwyBYyN/FiBvWVT6nUBRwu1QIWprx4VuorJmGQcOCTsA36NVyxPy
 ZPBlm+yy4lVHviGznOFYJmbEAqbk3Eu+C3rdev9K5ig8KEvyqbEKIcpXYcOpXs+U18NUHKSGggDFv66NN2eUY2EbXL5/KKLjII1s+P7DdkiQAnuskVIuHi0C
 tSOHHpEgankhnQ0MRXhvnzh1MugLpF6A9FGyXeNbr0/w6OGNNnhtyWB9nhYTD1yIsXFlGOjllSdGy/3zVkspNxuVpiqb9tsodGFNf+hYVy0=
Subject: Re: [Buildroot] [PATCH v2] package/libcurl: Use certificate bundle
 conditionally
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSWduYWN5LA0KDQpPbiAzMC8wMy8yMDI2LCBJZ25hY3kgR2F3xJlkemtpIHdyb3RlOg0KPiBD
b25maWd1cmUgd2l0aCAtLXdpdGgtY2EtYnVuZGxlIG9wdGlvbiBvbmx5IGlmIHBhY2thZ2UgY2Et
Y2VydGlmaWNhdGVzDQo+IGlzIHNlbGVjdGVkLCBvdGhlcndpc2UgY3VybCB3aWxsIGZhaWwgY29u
bmVjdGluZyB3aXRoIEhUVFBTLCBzaW5jZSB0aGUNCj4gc3BlY2lmaWVkIC9ldGMvc3NsL2NlcnRz
L2NhLWNlcnRpZmljYXRlcy5jcnQgZmlsZSBkb2VzIG5vdCBleGlzdC4NCg0KSSBjb25maXJtIHRo
ZSBiZWhhdmlvdXI6IHdpdGggYSBoYXNoZWQgQ0EgZGlyZWN0b3J5IGFuZCBhIGNvbmZpZ3VyZWQN
CmJ1dCBtaXNzaW5nIGJ1bmRsZSwgY3VybCBnaXZlcyB1cCBpbnN0ZWFkIG9mIGZhbGxpbmcgYmFj
ayB0byB0aGUNCmRpcmVjdG9yeToNCg0KICAkIGN1cmwgLS1jYWNlcnQgL25vbmV4aXN0ZW50L2Nh
LmNydCAtLWNhcGF0aCAvZXRjL3NzbC9jZXJ0cyBodHRwczovL3d3dy5rZXJuZWwub3JnLw0KICBj
dXJsOiAoNzcpIGVycm9yIHNldHRpbmcgY2VydGlmaWNhdGUgZmlsZTogL25vbmV4aXN0ZW50L2Nh
LmNydA0KICAkIGN1cmwgLS1jYXBhdGggL2V0Yy9zc2wvY2VydHMgaHR0cHM6Ly93d3cua2VybmVs
Lm9yZy8NCiAgKHdvcmtzKQ0KDQpTbyBzaW5jZSA1YTYzZWUzYzA5IGV2ZXJ5Ym9keSB3aG8gcG9w
dWxhdGVzIC9ldGMvc3NsL2NlcnRzIGJ5IGhhbmQNCihyb290ZnMgb3ZlcmxheSwgb3duIENBIG9u
bHkpIHdpdGhvdXQgdGhlIGNhLWNlcnRpZmljYXRlcyBwYWNrYWdlIGhhcw0KaHR0cHMgYnJva2Vu
Lg0KDQo+ICtpZmVxICgkKEJSMl9QQUNLQUdFX0NBX0NFUlRJRklDQVRFUykseSkNCj4gK0xJQkNV
UkxfQ09ORl9PUFRTICs9IC0td2l0aC1jYS1idW5kbGU9L2V0Yy9zc2wvY2VydHMvY2EtY2VydGlm
aWNhdGVzLmNydA0KPiArZW5kaWYNCg0KQnVpbGQgdGVzdGVkIG9uIGN1cnJlbnQgbWFzdGVyICg3
ZjZmNjY4MGVlLCBsaWJjdXJsIDguMjQuMCksDQpib290bGluLWFybXY3LWdsaWJjLCBvcGVuc3Ns
IGJhY2tlbmQsIHdpdGhvdXQgY2EtY2VydGlmaWNhdGVzOg0KDQogIGJlZm9yZTogY3VybC1jb25m
aWcgLS1jYSAtPiAvZXRjL3NzbC9jZXJ0cy9jYS1jZXJ0aWZpY2F0ZXMuY3J0DQogIGFmdGVyOiAg
Y3VybC1jb25maWcgLS1jYSAtPiAoZW1wdHkpLCBjYSBwYXRoIHN0aWxsIC9ldGMvc3NsL2NlcnRz
DQoNClRocmVlIHNtYWxsIHRoaW5nczoNCg0KIC0gd2hlbiBjYS1jZXJ0aWZpY2F0ZXMgaXMgbm90
IHNlbGVjdGVkIHBsZWFzZSBwYXNzDQogICAtLXdpdGhvdXQtY2EtYnVuZGxlIGV4cGxpY2l0bHkg
aW4gYW4gZWxzZSBicmFuY2gsIHNvIHdlIGRvbid0IHJlbHkNCiAgIG9uIGNvbmZpZ3VyZSBub3Qg
YXV0by1kZXRlY3RpbmcgaXQgd2hlbiBjcm9zcy1jb21waWxpbmcNCiAtIG5pdDogbG93ZXJjYXNl
IGFmdGVyIHRoZSBwcmVmaXggaW4gdGhlIHN1YmplY3QgKCJwYWNrYWdlL2xpYmN1cmw6DQogICB1
c2UgY2VydGlmaWNhdGUgYnVuZGxlIGNvbmRpdGlvbmFsbHkiKQ0KIC0gcGxlYXNlIGFkZCBhIEZp
eGVzOiBsaW5lIHBvaW50aW5nIHRvIDVhNjNlZTNjMDkgaW4gdGhlIHVzdWFsIGZvcm0sDQogICBh
bmQgbm90ZSB0aGF0IHNvbWVib2R5IHNoaXBwaW5nIG9ubHkgaGlzIG93biBidW5kbGUgYXQgdGhh
dCBwYXRoDQogICB3aXRob3V0IHRoZSBjYS1jZXJ0aWZpY2F0ZXMgcGFja2FnZSBub3cgbmVlZHMg
Q1VSTF9DQV9CVU5ETEUgb3INCiAgIC0tY2FjZXJ0OyBJIHRoaW5rIHRoaXMgaXMgYWNjZXB0YWJs
ZSwgYnV0IGl0J3Mgd29ydGggYSBsaW5lIGluIHRoZQ0KICAgY29tbWl0IGxvZy4NCg0KV2l0aCB0
aGF0Og0KUmV2aWV3ZWQtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRp
ZW5naW5lZXJpbmcuY29tPg0KVGVzdGVkLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1bGlvLmJlbmV0
dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4NCltidWlsZCB0ZXN0ZWQsIGJlaGF2aW91ciBjaGVj
a2VkIHdpdGggaG9zdCBjdXJsIDguMTQuMV0NCg0KQmVzdCByZWdhcmRzDQpHaXVsaW8NCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWls
aW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qu
b3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
