Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68566606A329
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 15:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gsCS6qaf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 68A6840B9A;
	Fri, 11 Dec 2026 15:27:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JtWDVPQmQ_F1; Fri, 11 Dec 2026 15:27:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7586F40B7B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797002855;
	b=MXqgpVHgYciBxUGJpOmCAYMNFfy/cG/NyBx1lTAwpLHWqRL22hgK0mG1GzXpepS+QJFO
	 e8XhZb1H/P3CuPHL8KdBYcyTz0lA/kq7Z4heMFC3PhnRjah4JPaZxVLsA9IqOlgUWYK97
	 rX1PWjWpEteaVYqvegVWo/Ywudn0s/mBxfldxvIqo0RPDdw9NKWGZROSqbizuE32yAhY1
	 AX/HwDCn5ENo/NMZKWExIFn/SNswcaVY2iUaXQcec+AE2j4tGYIuX/MnFTac0y/LhDXzS
	 l2hOzShQ6Dd/6cWIWjQ3+w1Us3dn2ZIK9Fq0jZ5BYz1b+hSJjLOOA2pNyCaQV9btvQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797002855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=yBoxDGQ5ISOD4ooLSBIjYq+StJ/rWyPReKLPwxSdUbE=;
	b=Jw5KcoBTeM2k0Tbo3E+ghAx4lEglDNmVjPxUF/rmmAILqZJqxkHlKibrmATqhYsFatOA
	 +Y1nf3uYsLnRDOrLYJpjmfNfoyA5c+87V5BBovJq4UTpuZDk2K2UZgAV8V9biIbP6cvHu
	 oBollDOIk6Ttx1xATwBQ5WnasJplb92f7hWsgETvck+2KOc7PKoKt4NUu2WIOLJYuhXKZ
	 MscESONYX4T8hO+N751GJpMHsXoJdYarrw0hF0LnApAzYCU4KCR2XdtwV4JSL66YmUXEs
	 i9xoiQLXwprIkAuZ9TrGQk4CvmH7W9IIBYXBtSA3co9fQv+6vxdPfgmxN9Jjl7s8qlA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797002855;
	bh=yBoxDGQ5ISOD4ooLSBIjYq+StJ/rWyPReKLPwxSdUbE=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=gsCS6qaf0DxNIIvvj4t/3w9fxMBLD2CY5DwTerdzB/LFK2jUfcByLnKG4eMgv3wxd
	 2PjyoU1JHX+Vc7LIoXwfpMAAHH4bWFivXRKgDOez3S2dzQNtclloClCZDFEgWtxvi1
	 mQXUS9dcJHepGJ0gK5fdv/Plcxz6ZEbg9qspjy3A3Jt+ym4sAOm2t4ddaNAqsGll3w
	 G4Renn0k2AkTgR642NiWb0czVQZpwCNR7Q/slXngXMfDEeBxXOg3wUEzt1kR6p9r7e
	 Iren2EuE8JzeAvF4AB7J/S8z2R1fe8VMzuF2HZdvEIjmiUWqGDOuSHfxoXZgkBHpyh
	 bpLPAKviIlI8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7586F40B7B;
	Fri, 11 Dec 2026 15:27:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BF9AA2FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 15:27:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B165640B7B
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 15:27:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L_7kb77C5H64 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 15:27:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6E3E40B76
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B6E3E40B76
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 15:27:31 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 03EE12C85605;
 Fri, 11 Dec 2026 16:27:28 +0100 (CET)
Message-ID: <2ec00207-c121-49b8-a614-ebf815b31364@bubu1.eu>
Date: Fri, 11 Dec 2026 16:27:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Ignacy_Gaw=C4=99dzki?=
 <ignacy.gawedzki@green-communications.fr>, buildroot@buildroot.org
References: <axwE4a2eTLybT3Pt@zenon.in.qult.net>
Content-Language: en-US
In-Reply-To: <axwE4a2eTLybT3Pt@zenon.in.qult.net>
Subject: Re: [Buildroot] [PATCH] Makefile: fix setting of SOURCE_DATE_EPOCH
 with git.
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSWduYWN5LAoKT24gMTIvMTEvMjYgMTU6MTcsIElnbmFjeSBHYXfEmWR6a2kgd3JvdGU6Cj4g
U2luY2UgNTZjYzZmYTJjNzFlZmYyN2VmY2I2NmQ2MGYyNTRkYTA0NDM5YWMxOCwgR0lUIGlzIG5v
IGxvbmdlcgo+IGRlZmluZWQgZ2xvYmFsbHkgYWZ0ZXIgaW5jbHVkaW5nIHBhY2thZ2UvcGtnLWRv
d25sb2FkLm1rLiAgVGhlcmVmb3JlLAo+IHdoZW4gQlIyX1JFUFJPRFVDSUJMRT15LCB0aGUgY29t
bWFuZCB1c2VkIHRvIHNldCBCUjJfVkVSU0lPTl9HSVRfRVBPQ0gKPiBmYWlscyBhbmQgU09VUkNF
X0RBVEVfRVBPQ0ggYWx3YXlzIGZhbGxzIGJhY2sgdG8gQlIyX1ZFUlNJT05fRVBPQ0guCj4gCj4g
QSB3b3JraW5nIHNvbHV0aW9uIGlzIHRvIHVzZSAkKGNhbGwgcXN0cmlwLCQoQlIyX0dJVCkpIGV4
cGxpY2l0bHkKPiBpbnN0ZWFkLgo+IAo+IFNpZ25lZC1vZmYtYnk6IElnbmFjeSBHYXfEmWR6a2kg
PGlnbmFjeS5nYXdlZHpraUBncmVlbi1jb21tdW5pY2F0aW9ucy5mcj4KPiAtLS0KPiAgIE1ha2Vm
aWxlIHwgNCArKystCj4gICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL01ha2VmaWxlIGIvTWFrZWZpbGUKPiBpbmRleCA0MmFj
MzFmMDdjLi4xZWFlYTJkNGJjIDEwMDY0NAo+IC0tLSBhL01ha2VmaWxlCj4gKysrIGIvTWFrZWZp
bGUKPiBAQCAtNTI5LDcgKzUyOSw5IEBAIGlmZXEgKCQoQlIyX1JFUFJPRFVDSUJMRSkseSkKPiAg
ICMgSWYgU09VUkNFX0RBVEVfRVBPQ0ggaGFzIG5vdCBiZWVuIHNldCB0aGVuIHVzZSB0aGUgY29t
bWl0IGRhdGUsIG9yIHRoZSBsYXN0Cj4gICAjIHJlbGVhc2UgZGF0ZSBpZiB0aGUgc291cmNlIHRy
ZWUgaXMgbm90IHdpdGhpbiBhIEdpdCByZXBvc2l0b3J5Lgo+ICAgIyBTZWU6IGh0dHBzOi8vcmVw
cm9kdWNpYmxlLWJ1aWxkcy5vcmcvc3BlY3Mvc291cmNlLWRhdGUtZXBvY2gvCj4gLUJSMl9WRVJT
SU9OX0dJVF9FUE9DSCA6PSAkKHNoZWxsICQoR0lUKSBsb2cgLTEgLS1mb3JtYXQ9JWF0IDI+IC9k
ZXYvbnVsbCkKPiAraWZuZXEgKCQoY2FsbCBxc3RyaXAsJChCUjJfR0lUKSksKQo+ICtCUjJfVkVS
U0lPTl9HSVRfRVBPQ0ggOj0gJChzaGVsbCAkKGNhbGwgcXN0cmlwLCQoQlIyX0dJVCkpIGxvZyAt
MSAtLWZvcm1hdD0lYXQgMj4gL2Rldi9udWxsKQo+ICtlbmRpZgoKRG8gd2UgYWN0dWFsbHkgbmVl
ZCB0aGUgaWYgZ3VhcmQ/IEkgc3VwcG9zZSBpdCBkb2Vzbid0IGh1cnQsIGJ1dCBpdCdzIApub3Qg
ZXhwbGFpbmVkIGluIHRoZSBjb21taXQgbWVzc2FnZSBpZiB0aGlzIGFjdHVhbGx5IGZpeGVzIGFu
eXRoaW5nIG92ZXIgCmp1c3Qgc3dpdGNoaW5nIHRoZSBjYWxsIHRvICQoY2FsbCBxc3RyaXAsJChC
UjJfR0lUKS4gQ291bGQgeW91IGNsYXJpZnkgdGhpcz8KCj4gICBleHBvcnQgU09VUkNFX0RBVEVf
RVBPQ0ggPz0gJChvciAkKEJSMl9WRVJTSU9OX0dJVF9FUE9DSCksJChCUjJfVkVSU0lPTl9FUE9D
SCkpCj4gICBlbmRpZgo+ICAgCgpCZXN0LApNYXJjdXMKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RA
YnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5m
by9idWlsZHJvb3QK
