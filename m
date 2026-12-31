Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8623606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 21:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lq+V2MUB;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n1srf0pP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 990F480BB8;
	Thu, 31 Dec 2026 21:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QcNjhNgLmHHR; Thu, 31 Dec 2026 21:04:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 56D3980AD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798751099;
	b=kaX0rksbBh95fA9AM23rzPZ+VbilaA6PXW7e3mOXZ0UCffmRTFCABlPWzeMNOLr4XSCp
	 j19H7U9d4bOECRiUKE7WYjaHT2EuWqUkol7mUfb3YJV6IRrYmTZMuhjgFA/BPf1GMCilm
	 29BYJSB77M2djVatzpU/uKJXGQ8X8a1PxUTd9pjmhHn6ZpugnsucXwKYCG9LkljyJEU+L
	 VmHxCyA0oFLi35uvmPQq1wLqA8NsvDzsReGl7ov5JhJ49fmBBZZe7RXeJp6LdQSofFJGc
	 V1uO9ImLpqG/uzpVRQO81Fp75dup6AqR3Zb7wUq92JwPYalLiiRT527KKcJVpF/mArg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798751099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=uf+751srlincqfKyD4uYXExTGHwmhPNoliXMbTgceSI=;
	b=IUnFG3Edz+lAlRVhru9657qxq1NoOGs/XpkFeae3uSXNBwK5/AhOab7jywsmzWRyi+eP
	 WAI8iGDgxUji622Rh7fxMzJzZFJImEW+6P995C1V3jj/gl2tcf26vPPP+EWZErnINP2BJ
	 OJyKxMkuCL6Xr9IXxMR6NoucTLV3E/7sj2+dG+SFZqNA4ECwuKzt4xBSUPBDouh6bUaY7
	 Bn3zuf93ZJVoj0aEkqu87mQGQqokicCzRXN9mzBfGdvoKSX3q+sM2JpEhG4cSIrTPAKzi
	 FqFPmreGzM4ns0H94++3QPZUnV5zb1BMa4vbBmiVttKVZgI17ZpQH+Z+QknKKfR/7VA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798751099;
	bh=uf+751srlincqfKyD4uYXExTGHwmhPNoliXMbTgceSI=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lq+V2MUBGuJ8pq/oyXD3ZGPG3wR12LEnkKHHfdSM4bymrUQdS3WZLvu07OU8Mtu0r
	 UMZJ9ZJcbM4fNt49D85TonzGJNq+lewYWJV5UiC3jQmSB4ruE4LX0kfk8WhFIFfHIx
	 y+WyeVm0FbMs5EIwpqBWtjFa7HJKfTESuALrxSgE/DI6pQKW+JezuVi7PyVlHYtJFh
	 zpy5VRqxLcCpv97aM/AJBhxWXi27q3jEPe4mVgvpWbW4pQlKbFaw5DlVZw/p8gByfW
	 pAHE90zaLsLi+V9sa/j7QoPPEjkZ9U9Bgq+Qc0mrHLaT6W+/Q+cylj47qfkdSNWIO9
	 Wb9tSAJG5tMbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56D3980AD3;
	Thu, 31 Dec 2026 21:04:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 492BF2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:04:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 42F634029F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:04:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wlGwctnEzPdn for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 21:04:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 86484400B7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::122b"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=n1srf0pP
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com
 [IPv6:2607:f8b0:4864:20::122b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86484400B7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:04:52 +0000 (UTC)
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b546061d58so4210792c88.1
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798751092; x=1799355892;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WnoK4eKBM42llFtuc1pGpiTazn0+Vw9h8kykG3ltC0Y=;
 b=n1srf0pP5kFGhYpvkIdtgYmumLUVymGWk03TVpiVVdtD07oQyn6Wn9fc3fnf2IZQCw
 IMoC7KDUbJjNhEyuGIh+5Qa3glYzsrb9LS0BPQ6R9lVVWuWJ6eB9Ogpy0BSJRbx0Oy0Z
 5pT0JTwQXPIDPr6brOsJh/Lrtc3nwdzd5ndYHpFRaHtaBf0zJBvINJyv6vdOsSFrE4LM
 3ucbRVDrzhoI3cyQOt5irEjSMNPK+FK61zG0PUO1FRMjHiAuRz7fSam99ysu/8xu1dIa
 e6qfvWTVpPZNdkC0GptY5AxI64T1e3LI8JOPFuoT1hdyqM+Fron42uZUxu+YHGz7dNCG
 eW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798751092; x=1799355892;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WnoK4eKBM42llFtuc1pGpiTazn0+Vw9h8kykG3ltC0Y=;
 b=DwnTo8CpTnP8Sxn6R6uTufbCTzWIIv7h+C+CC3jQ5JOkwiyBGbEgiIvFFhMxSDJZTn
 9zjpWNa7GvrEQ3Uc6jL0mGC5TEbh4ov3NfFGzROJx7rbG/z5otUtwulPLlLX3kKYFZYI
 nnTMCpkoyENOssudfm0VGczMadHF6EBMzeION9gLQmbveGta5EQzIQOi517iAVn3QAwZ
 5GhwGgXjOBLmdJ5nA5kouN8fKsLz1ycu7Cx77hnJilmd06Dhif9W4tLDJecxXXvIrGZz
 lOx+EYWmcJM5AGGxetQPbHigaqUVKUCYGTxrbnKfvrtrPQVSVcJr8nFka1gPBu+GziPW
 dBmQ==
X-Gm-Message-State: AB4q+uE50d0VfLKcpJChP3PNOSRtSRjS9UeTLqA6Hrnab/B5kUaxpZvQ
 AXtYF6jR1LOVAXIkgc5OU/x9/Esb3IOvokmKkAbXcN5LAQ4SlkGiQTX3+Uv/1TT4mT1NExOFewg
 lXxUxQjOzdPQ3JpwevKzB8/8thm1Xb/6DLYrIEnbs7gYfCqi9MMYPITM=
X-Gm-Gg: AZFdTZcfxYy4u2FQkrEci64i3urrMFfLBm2qheOlQvN6FUGXI6PUGmla0Kxe3jk+XCt
 V9iDM+TdeKC284zRFEoP6fs51Gn9a4hJFsv/stJLWzBkE/CsvQmUcZEUIGJNMwSiqa7SgAMLjYg
 YIBND+WD2lM8pxLks+bLDDGUjEq8gHPEDi3QF7iedMEOGeLN+MbKAdvX8KtbneU0UChQVtgHjjE
 XQT68Mtmzu8IjyH+m8a9Y5fCLMFL2/cpgkb1f3l4FKirhbhPBn7QBL8tc6CVmvKujCTbpmVheqK
 Eh+bplUuPzszHetT5wxY5fno43gpBFOenyAyEXdnXSbjeDZFHYvJPUDanpr9B1C1TJXdPB3zdto
 zcwbs5KVdx3l+aUNXjSkpaECIE9BN98n/K+Bjyj4fiqNO+JvhsYdDpWE4kGFmbD/LydXT5CVnss
 VCCo/u+NiwS251PFjKcSiYnOd7fBV2HHrhTXWLYxdoPxpMTpb5dB+NLcnujFE3pNbFVIR91LxsF
 O6WugfH
X-Received: by 2002:a05:7022:b158:20b0:1bc:4eba:e2a6 with SMTP id
 a92af1059eb24-1c9b89493a1mr28274272c88.25.1798751091975; Thu, 31 Dec 2026
 13:04:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-5-j@j-ernberg.se>
 <179801602332.3730859.17838072936782140506@benettiengineering.com>
 <a1d8cb77-5a7a-4a37-b350-3edd958b3030@actia.se>
In-Reply-To: <a1d8cb77-5a7a-4a37-b350-3edd958b3030@actia.se>
From: John Ernberg <j@j-ernberg.se>
Date: Thu, 31 Dec 2026 22:04:39 +0100
X-Gm-Features: Aa3M54pTydJ-NJZQmPurCb90gaWvlJI7YibKGu7k92N3MHsrR5-EDwhm29_c4FY
Message-ID: <CAAHg4ZhibBPnU8R6FY3ELgstjGVe=0H+BDjK=XCBLSbLZXTr2A@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, John Ernberg <john.ernberg@actia.se>
Subject: Re: [Buildroot] [PATCH v2 4/8] package/{skeleton-init-,
 }systemd: Install legacy.conf from the systemd package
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKT24gVHVlLCBEZWMgMjksIDIwMjYgYXQgMzowMeKAr1BNIEpvaG4gRXJuYmVy
ZyA8am9obi5lcm5iZXJnQGFjdGlhLnNlPiB3cm90ZToKPgo+IEhpIEdpdWxpbywKPgo+IE9uIDIz
LzEyLzIwMjYgMDk6NTYsIEdpdWxpbyBCZW5ldHRpIHdyb3RlOgo+ID4gSGkgSm9obiwKPiA+Cj4g
Pj4gK2RlZmluZSBTWVNURU1EX0lOU1RBTExfQ1VTVE9NX0xFR0FDWV9DT05GX0hPT0sKPiA+PiAr
ICAgICAkKElOU1RBTEwpIC1tIDA2NDQgJChTWVNURU1EX1BLR0RJUikvbGVnYWN5LmNvbmYgJChU
QVJHRVRfRElSKS91c3IvbGliL3RtcGZpbGVzLmQKPiA+PiArZW5kZWYKPiA+Cj4gPiBNb3Zpbmcg
dGhpcyB0byBhIHN5c3RlbWQgcG9zdC1pbnN0YWxsIGhvb2sgbWFrZXMgdGhlIG92ZXJyaWRlIG9y
ZGVyCj4gPiBleHBsaWNpdC4gQ291bGQgeW91IGtlZXAgdGhlIG9yaWdpbmFsIGluc3RhbGwgLUQg
Zm9ybSB3aXRoIHRoZSBmdWxsCj4gPiBkZXN0aW5hdGlvbiAkKFRBUkdFVF9ESVIpL3Vzci9saWIv
dG1wZmlsZXMuZC9sZWdhY3kuY29uZj8gSSB0cmllZCB0aGUKPiA+IG5ldyBjb21tYW5kIHdpdGgg
dXNyL2xpYiBwcmVzZW50IGFuZCB0bXBmaWxlcy5kIGFic2VudC4gSXQgY3JlYXRlZCBhCj4gPiBy
ZWd1bGFyIGZpbGUgbmFtZWQgdG1wZmlsZXMuZC4gQW4gZXhwbGljaXQgZmlsZW5hbWUgYWxzbyBk
b2N1bWVudHMgd2hpY2gKPiA+IGZpbGUgaXMgYmVpbmcgcmVwbGFjZWQuCj4KPiBzeXN0ZW1kIGhh
cyBiZWVuIHVwZGF0ZWQgc2V2ZXJhbCB0aW1lcyBzaW5jZSB0aGlzIHBhdGNoLCB3aXRoIHRoZQo+
IGN1cnJlbnQgc3lzdGVtZCB2ZXJzaW9uIGl0IGxvb2tzIGxpa2UgdGhpcyBmaWxlIGNhbiBzaW1w
bHkgYmUgZGVsZXRlZAo+IGluc3RlYWQuIHN5c3RlbWQgMjYwIHJlbW92ZWQgdGhlIHN5c3YtZ2Vu
ZXJhdG9yIHdoaWNoIG5lZWRlZCB0aGUgc3Vic3lzCj4gcGF0aCwgdGhlIHJlc3QgaXMgaWRlbnRp
Y2FsIHdpdGggdGhlIGxlZ2FjeS5jb25mIHVwc3RyZWFtLgo+CgpJIGxvb2tlZCBhdCBpdCBpbiBt
b3JlIGRldGFpbCBmb3IgYSBwb3RlbnRpYWwgdjMgb2YgdGhlIHBhdGNoIGFuZApkZXRlcm1pbmVk
IHRoYXQgc3lzdGVtZCBieSBkZWZhdWx0IG5vIGxvbmdlciBpbnN0YWxscyBhbnkgbGVnYWN5LmNv
bmYuClNvIGVpdGhlciB3ZSBrZWVwIHRoZSBmaWxlIGluIHNrZWxldG9uIGFzIGlzLCBvciB3ZSBy
ZW1vdmUgaXQgYW5kIHRlbGwKc3lzdGVtZCB0byBpbnN0YWxsIHRoZWlyIG93biBmaWxlLCB3aGlj
aCBpcyBkZXByZWNhdGVkIGFuZCBzdWJqZWN0IGZvcgpyZW1vdmFsIGluIHNvbWUgZnV0dXJlIHN5
c3RlbWQgcmVsZWFzZS4KClRvIG1lIGl0J3MgYmV0dGVyIHRvIGp1c3QgbGVhdmUgaXQgYXMgaXQg
aXMgbm93LCBhcyB0aGF0IGlzIGxlc3MKcGF0Y2hlcyB0byBkZWFsIHdpdGggZm9yIGV2ZXJ5b25l
LgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJv
b3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVp
bGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
