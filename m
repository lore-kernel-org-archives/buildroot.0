Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824E7606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 09:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bNPBAYc5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=sKPu10YG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C4FF40AEB;
	Sun, 20 Dec 2026 09:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gm8mb4_x0Kyr; Sun, 20 Dec 2026 09:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0064D40AC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797760577;
	b=mvwhhmol7Sq3krSJOaDvqHutdM9gDzU2r4KES8nrbmxF2QeF30TQELtV01p/+qq2EOa2
	 v2TnFkaz3p4ll6aoDIvVt6xoyz6pkkr9m4rt0MBGeASKlN7/GU8vtlA7lTS/KMre0UOjc
	 eAG/OLwqY/aLg00ECSZxbOWGTf2dwCpU4QpdaSmA61lj5p+j6fNg8KZHwd4HqJ+AEkzlz
	 7+zBxOyrqmKOtRt51YA23aZuytvNhuPuUj2Z6qRbPa3z3uaCX/2kGLf4lVTxQrmlfm5Vg
	 Ine0YF4rUCs7IKEsnRwpgWXOy8Az1lPvJ/o089L2SM+EWLsuCSZ6jHu2e2BGWKcwahw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797760577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TO9otgJKZ3XfRUXfJ1IZs8ZyvDSs6gQx7wy9FoBxxhY=;
	b=OAhfmy0miBvj6kZDnD4KKgjD7Bc8K2rkaLpgEdzvX8shZX/fw6y935QdG6OB43pgLBUW
	 yzNPaETCYvNtWetEqrRIycEPTO6NYC72au2Dm/fOdgsjEzHwqnLWnRR7e+PVp9gXNDmij
	 Gixa11UoAvlc88mJBrChd2r6UOEOLF41QW3LF3LSRs9xi+cMxWMrjJwjZTpuJMXI9OFQ/
	 AuGjXX4ycmQ/txQjcgXugRgxhadGu2jn5NtqQne7NH0gZka4Yi1pONG0A+LKlhZXLzwqe
	 vQU1/dUPHvMyEIz2TmOOAr5ln9/DXEyW+ZG7B6e5o3lnCS9V/9/fl+rD6U5qaqVNTWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797760577;
	bh=TO9otgJKZ3XfRUXfJ1IZs8ZyvDSs6gQx7wy9FoBxxhY=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bNPBAYc5IGCGP0ORqAjYedgNWzywX3eMlTtLF4D7NsY+lUBoGHlN5PIduHV9cPg3S
	 7td069k2aZ1CiVuc4KyWp58oO0niV7J7846j/HNCaKC6L8CDKk+9yPEE8TAqUzFQF5
	 Ra5rEZNHg9mDWrQGEldnuJZcyjVBZI6RfSd5D4eRmXty8FXIok6hB5MQWVbU7RjIrV
	 +bSh3YoZKxZZZgAAWrhmGeyKKTRCaCG9g81tzcP4IpXpbQBNe2vBCDJZQU6DQImRds
	 saFdwg5XnP5aP/U7pvj46XX2HhtoldrzZbrJiqT2Nw8hWBTk4vePh4CzMfYMGArDJ1
	 NZWmvjwKoVpIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0064D40AC5;
	Sun, 20 Dec 2026 09:56:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C77E636A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 09:56:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B8B4A4008C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 09:56:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hmx67obw384V for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 09:56:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F2FD74004D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sKPu10YG
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F2FD74004D
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 09:56:13 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c5990c7b0cdso196630966b.3
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 01:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797760571; x=1798365371; darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zwIIu+BbtrNP7tOxsjo7nULNki0GMtsF/OmIRcuRYNg=;
 b=sKPu10YG/iz8ewxR6e8QV/9Z/rOWHvmbY7Bim1ZkEEfpqx/lQf9BpT43LT+MGvVtq1
 A72cKdi55WSjrJKT2CGcvQEQP6hMxQQ6w72LGglIgkNgTPqLdgAuk8kA8R3eHu9s2OML
 9oaY39FDUorhIGhYlkgIEIxv1UNJAzU064DUEle4vhj49dyC5tjps2lF4TeQtd4thLxt
 i8TGNUcraI6m1tuT3irljAG6ls/43zt2xcSd2H2VSR5FpWOxGoQ6hGMz7UazKp3cU6aj
 1aye4q+jqlqQM7IMxdmLVNqPxFYGQmoNnWzT+X02cYHXDd+x+y7yxuOcLDhUczFX09r4
 l5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797760571; x=1798365371;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zwIIu+BbtrNP7tOxsjo7nULNki0GMtsF/OmIRcuRYNg=;
 b=L9KpRb6k0WuXYfBAhOkxalpLO1rxUdNeZuoICy+9XFbuBB2R2CoG8LElV35ExPt3GB
 aREXxEKfnSF0GHsB+PbXR7YcAcsz4DpU0cTTOoXvYRclu8Dk5tGEpYHy6mrelFkhppEE
 fLb7RezEEC9ZDI1uEftIiodS3VofjemrAXQwmMt8CdKMiCT1wXNR5QYMSlSvA6UifyXg
 bDU0tzASnN8uHgIH5F3C9bleWjS1iL3JKPvLWkuuh+v9iUa7LWhNb7ykowUQRz7a4Fhd
 wWL2fZDRAwA9wVZ/wNU/oy1ew6z0O+6WD/V7PPMcglURI7oy3erQGFedgt/c/uSwui8I
 XYpw==
X-Gm-Message-State: AB4q+uFMfEgzhg+t87YuyXF/6kITzLvvns3sSgVY8bGiWlmmRaA8U4qT
 ernPqFvRyN9HiJuJcbHHATJWcvNdb3sDv/zkLr1UyvMYMNthkGcS+stSXGjASlNnF/KmjICgUv5
 dmJmEjlTM2QB5Tvf7XDUNK/OpsBSY8Wg=
X-Gm-Gg: AZFdTZfau1h1n6QF1UpY4NUnm96foW6Wo2OtYHVo4SP6Qibu7o3scstogOH3bEDILJJ
 TE//kzHPhGs8cu3sQvZ5xIL2R1FFB4/I86PW03xasRUZfWXlt+NXV/Ze5TjdgCt6PVSvGuJydqx
 FG5wNTdkEvpkHpbhJj+eAWMHsIJYvBLt8TYZq7/UTWvIBkT0xcgELF9FCacFYZMEUGpcHWeY506
 ZRK8W0Zk7bamEO9CIJ5sFN/COwzwz/p8Sq3pDajjBwDDbnQrqvuxgM76BJtCnDv+ciCYDpnnxqt
 NYLo/W+2eqsPR+Xl1/+fMSL2Aomb3TspV7+9s5/G6qGmUNMfSqPv6rO/Yar6w7k/uqVLfLnSyAb
 PTRtPbRVvtME7DhVv6a8dMHyfVXVgrnm8d6+h2nf7j44J2+52fyuc7Wc9
X-Received: by 2002:a17:907:9686:b0:c55:8609:1d33 with SMTP id
 a640c23a62f3a-c599c693f6fmr205812966b.24.1797760571296; Sun, 20 Dec 2026
 01:56:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219223202.3026791-1-yegorslists@googlemail.com>
 <20261219231558.229118-1-buildroot@bubu1.eu>
In-Reply-To: <20261219231558.229118-1-buildroot@bubu1.eu>
From: Yegor Yefremov <yegorslists@googlemail.com>
Date: Sun, 20 Dec 2026 10:55:58 +0100
X-Gm-Features: Aa3M54qsM8jcvfL_Z9XOUbc6bejSPCZRj1XdFcAX5milznOBgkoWu25absjJZI0
Message-ID: <CAGm1_kti5boKhkhEMfH7ckBXL3Yg1iaU8NyOAupnE264MRvZ1A@mail.gmail.com>
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Colin Foster <colin.foster@in-advantage.com>
Subject: Re: [Buildroot] [PATCH] package/python-tftpy: fix build without
 host-python-wheel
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFyY3VzLAoKT24gU3VuLCBEZWMgMjAsIDIwMjYgYXQgMTI6MTbigK9BTSBNYXJjdXMgSG9m
Zm1hbm4gPGJ1aWxkcm9vdEBidWJ1MS5ldT4gd3JvdGU6Cj4KPiBPbiAxMi8xOS8yNiAyMzozMiwg
WWVnb3IgWWVmcmVtb3Ygd3JvdGU6Cj4gPiB0ZnRweSBsaXN0cyB3aGVlbCBpbiB0aGUgYnVpbGQt
c3lzdGVtIHJlcXVpcmVtZW50cyBvZiBpdHMKPiA+IHB5cHJvamVjdC50b21sLCBzbyB0aGUgYnVp
bGQgZmFpbHMgd2hlbiBub3RoaW5nIGVsc2UgaGFzIGluc3RhbGxlZAo+ID4gaG9zdC1weXRob24t
d2hlZWwgYmVmb3JlaGFuZDoKPiA+Cj4gPiAgIEVSUk9SIFVubWV0IGRlcGVuZGVuY2llcyAoY2hl
Y2tlZCBhZ2FpbnN0IC4uLi9vdXRwdXQvaG9zdC9iaW4vcHl0aG9uMyk6Cj4gPiAgICAgICAgICAg
d2hlZWwKPiA+ICAgICAgICAgICAgICAgICAgIHdhbnRlZDogYW55Cj4gPiAgICAgICAgICAgICAg
ICAgICBmb3VuZDogbm90IGluc3RhbGxlZAo+ID4KPiA+IEFkZCBhIHBhdGNoLCBzdWJtaXR0ZWQg
dXBzdHJlYW0sIHRoYXQgZHJvcHMgd2hlZWwgZnJvbSB0aGVzZQo+ID4gcmVxdWlyZW1lbnRzLCBh
cyBzZXR1cHRvb2xzLmJ1aWxkX21ldGEgZG9lc24ndCBuZWVkIGl0LiBUaGlzIGZpeGVzCj4gPiBi
b3RoIHRoZSB0YXJnZXQgYW5kIHRoZSBob3N0IHZhcmlhbnQsIHdoaWNoIGFyZSBidWlsdCB3aXRo
IHRoZSBob3N0Cj4gPiBQeXRob24gaW50ZXJwcmV0ZXIuCj4gPgo+ID4gVGhpcyBpc3N1ZSBoYXMg
YmVlbiBwcmVzZW50IHNpbmNlIGNvbW1pdCAxM2IyNDJmZGFmNzcKPiA+ICgicGFja2FnZS9weXRo
b24tc2V0dXB0b29sczogcmVtb3ZlIG9ic29sZXRlIHdoZWVsIGRlcGVuZGVuY3kiKSwgYXMKPiA+
IGhvc3QtcHl0aG9uLXdoZWVsIHdhcyBwdWxsZWQgaW4gYnkgaG9zdC1weXRob24tc2V0dXB0b29s
cyB1bnRpbCB0aGVuLgo+ID4gVGhhdCBjb21taXQgaXMgbm90IHBhcnQgb2YgYW55IHJlbGVhc2Ug
eWV0Lgo+ID4KPiA+IEZpeGVzOgo+ID4gaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9yZy9y
ZXN1bHRzLzkyZjQ3NmI3ZDVhNjA1NGViYzYyZTFiMzU0MjNkODA1MmMyMTgzYzUKPiA+Cj4gPiBG
aXhlczogMTNiMjQyZmRhZjc3N2ZiODVmYzNiZjEwZWU3NzAwNzgxNjk1NDcwNSAoInBhY2thZ2Uv
cHl0aG9uLXNldHVwdG9vbHM6IHJlbW92ZSBvYnNvbGV0ZSB3aGVlbCBkZXBlbmRlbmN5IikKPiA+
IEFzc2lzdGVkLWJ5OiBDbGF1ZGU6Y2xhdWRlLW9wdXMtNS01Cj4gPiBTaWduZWQtb2ZmLWJ5OiBZ
ZWdvciBZZWZyZW1vdiA8eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+Cj4KPiBBcHBsaWVkIHRv
IG1hc3RlciwgdGhhbmtzIQo+Cj4gT25lIG5vdGU6IEkgZmluZCB0aGVzZSBjbGF1ZGUgZ2VuZXJh
dGVkIGNvbW1pdCBtZXNzYWdlcyBwcmV0dHkgbXVjaAo+IGFsd2F5cyBvdmVybHkgdmVyYm9zZSB3
aGlsZSBhdCB0aGUgc2FtZSB0aW1lIG5vdCBmb2N1c2luZyBvbiB0aGUKPiBlc3NlbnRpYWwgcG9p
bnRzLiBUaGlzIGhhcyBhbGwgdGhlIGluZm8gdGhhdCBzaG91bGQgYmUgaW4gdGhpcyBjb21taXQK
PiBtZXNzYWdlLCB5ZXMsIGJ1dCBhdCB0aGUgc2FtZSB0aW1lIGl0IGNvdWxkIGFsc28gYmUgc28g
bXVjaCBtb3JlCj4gY29uc2NpY2UsIGVzcGVjaWFsbHkgYXMgd2UndmUgZG9uZSB0aGUgc2FtZSBm
aXggbXVsdGl1cGxlIHRpbWVzIGJ5IG5vdy4KPgo+IENvdWxkIHlvdSB0cnkgdG8gbWFrZSB5b3Vy
IGNvbW1pdCBtZXNzYWdlcyBhIGJpdCBsZXNzIHZlcmJvc2U/IChJIGRpZAo+IG5vdCBpbWFnaW5n
IGV2ZXIgc2F5aW5nIHRoaXMgYSB5ZWFyIGFnby4uLikKPgo+IEluIHRoaXMgY2FzZSBzb21ldGhp
bmcgbGlrZSAiQmFja3BvcnQgYW4gdXBzdHJlYW0gc3VibWl0dGVkIHBhdGNoIHRoYXQKPiByZW1v
dmVzIHRoZSB3aGVlbCBkZXBlbmRlbmN5IGZyb20gdGZ0cHkncyBidWlsZCBkZXBlbmRlbmNpZXMs
IGFzIHRoaXMgaXMgbm90Cj4gbmVlZGVkIG9uIG1vZGVybiBzZXR1cHRvb2xzIiBwbHVzIHRoZSBm
aXhlcyB0YWcgd291bGQgYmUgcXVpdGUgZW5vdWdoCj4gaGVyZSwgSSB0aGluaz8KCkkgZm9yd2Fy
ZGVkIHlvdXIgY29tbWVudHMgdG8gQ2xhdWRlIGFuZCBpdCBwcm9taXNlZCB0byBjcmVhdGUgc2hv
cnRlcgpjb21taXQgbWVzc2FnZXMgOi0pIFRoaXMga2luZCBvZiBpbnB1dCBjb3VsZCBmaXJzdCBv
ZiBhbGwgZ28gaW50byBvdXIKZ2VuZXJhbCBCUiBkb2N1bWVudGF0aW9uIGFuZCBsYXRlciBpbnRv
IEFHRU5UUy5tZCBpZiB3ZSBhcmUgZXZlciB0bwppbnRyb2R1Y2Ugc3VjaCBhIGZpbGUuCgpDaGVl
cnMsClllZ29yCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9s
aXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
