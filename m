Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25195606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 13:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZY+2ljxf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oq58Uc2b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D539B606C4;
	Sat, 12 Dec 2026 13:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SA-euXxvhKko; Sat, 12 Dec 2026 13:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BFA84606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797083695;
	b=dMkSo9eMxMzCS4zXZzqUowouDbFpmY6Puc8z872RvT3yuGVWji7LV1tZNiWhTbp06CyL
	 TvrMVMKomQ0z+QOyWv8TRkM7QekNfQTgW7T0Nbyxnc/EzEaiYuW1UmPtxbCOR43wtJMej
	 5R4fjlALep2PAt+j+DyZnnU1rlIVysJfcHANKyZ+B3AtII2yuR0TIn2TWmMjgh1pBGoPM
	 0cIVIGtQz5exxiYJfP7klCd81S6hLptBMTprybgjlTx7UWveCmITcGHsxoEh/1+wlipym
	 1hIcRf+6HoZ6xYipdE1nAN36gt3E5GMrlwApIf3K5dhoAhkGnF8QhixSARBRI34yNJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZYPZiCUOjpccA3RLeh+WrfQQHrwBscJ9TlzduOwE1v4=;
	b=EWxkTGAjve8mjbCnUFa1p/ZtCzUvymfOR/iE4gtRjJpTE2/0a7x9031hNjFEJztnUgoB
	 leNo7ERpd83tyPsV8cTrHhB9VYlHtYn2/z9dTVNmDoSxLO598KJLg/KvOLdPLyw0o0HKS
	 X9qkCYlWW2FV3B3o8bcgF4pFn+LTQIqDNyU5LAtohX0nzZA3Je9TlMSHtpMh5OEozztIv
	 uC73wLF2B4ikZiL7x3EeSUD0lfErFEuLMDBNgUd3XvzIkRjaR0ynESdmep4aIDbXD7ZHN
	 3g/pXztuMu8JHvH0K2TPPj2oh3dIMmQF9P1b0If63WSO82bO8cN4yg4a8rt14rwSKpg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797083695;
	bh=ZYPZiCUOjpccA3RLeh+WrfQQHrwBscJ9TlzduOwE1v4=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZY+2ljxfFSzWEFC0BFG4NvCipCXtGS61dUYuUyk/9uClJ7G/ClIjbyRN+a+B9+F5z
	 MoBJdlf1Vm1k562qfxMYIXNZb/6adzhb+u1hmzUVgF2jutQ7H5cSA4PPbmFqesCIEt
	 HUQZMkWWPCQxLq4apNrXwfClSER9fHPvSdN1FZ1gA8dEPv6z596sAz+ozz3iNHMwTI
	 shfCp8FsGN5q4Uw3/ySGO8OizfbOHJKm2BzrK7jv5DOXTzodaGIx9QPZsHV60UuKQS
	 hCXrporTcN61GKwutkw9ndI8MTAporKomnj+I4mk+2KxAs6P5z/0MRiBSBz+ApjfP1
	 quPpjsX5et8PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFA84606A3;
	Sat, 12 Dec 2026 13:54:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D6DD36A
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 13:54:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3EF3740098
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 13:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ANRPu3kfqPWB for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 13:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E0BB1400C2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=oq58Uc2b
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E0BB1400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 13:54:52 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6bc48670259so2056000a12.0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 05:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797083691; x=1797688491; darn=buildroot.org;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fACWUgG0p33I6MdvN2p99jLibdgzCRn81ErZJiHoBfI=;
 b=oq58Uc2boVM1Ni7F1Z4BxhD6FxeozIGg/kPSuUk9gafIUX7FQGhAPtp7AE28QWr2O2
 6VjxsZ6gNW+H7KajrsJlIp5ynUHTZmqtjiZxOdK8JjytOJAjlXbkWhR/LblKNxV+n6so
 /tciRwFfJNKtwm3EwDYUHvnw6+vcwFljdPGL5CwZErEcZBXH2yfchoB9eTohxsv5fyq5
 6/S+Ge19Ow0iR3vxZ+quLzsziaM4qBQzIoDz1ovqrcHWDdOTYZko4QwnMxLyrStb9PIp
 GdB9hvSKWJUPTbauV+diCyI9+r9Rmaa0ScT9dhjeXSaArG8eAwPTQmFyIUiowi+pkr+C
 WpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797083691; x=1797688491;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fACWUgG0p33I6MdvN2p99jLibdgzCRn81ErZJiHoBfI=;
 b=pq3FNqfKk1P9ZmpLu3q7fjCWXJ5yCdimWAklcoQFsNt176nK8NQpH9IxKV93NK6Nax
 m2x67SLzzDkMF9zqwBxx1ECbZ8/5jQwYlhOBpPi504hO/CPfyyWa4VxaJ5ahUcXIIF6e
 UKE2x+HqS6AUKT4EUkEBbidJ6CDm6FRu15r73YNurz2cK4g0PiVm/fDE72ztxCShnxYq
 /Qz4faOWDSe+8Q8MdlXAjwMYwcUq90KbPxMmDa6ILl52uUj7s9iToOV6IB9Azsz1u4lv
 9+jEkn2a7WX2Uo/8IKehD39VZEU33EyuNcyXqqotbFLObhvLKppY9f9tOv/2u7qoid7H
 a+CA==
X-Gm-Message-State: AB4q+uEqLnJJnOF04ewyjI+yO74wk1VjH9Sf9NhXMfiUUCvhI8cODQuu
 cxSfVHy+jyuzTZxtWOE3pJZRDceRDf9xwIa/nyaLDJWvkCmsjvmjUQqu0qDeCFOAVw9CBSI4T/e
 jmBufcrfQXG7bAjoH1cteKLV0x9C8AbOGfnDQRKfVQCB3
X-Gm-Gg: AZFdTZdJ2nVI3kP1L3EBUNys3wOd0M37te9GJdUz6X6kLSMBliMksD9ihxq/xHOppf1
 syVCMGuyf27gZ7Gqt7wOdRlZuQgs8WCWR2k6PvOiiDtV2B+/FhvpiItZrjzkAWOQZpJi3oAmTzi
 70F4J343hvsxDUXscMHKkMNpR6sq6sPVHOINekrvy/z7/9ojdQdXsARQ1K1Mp/8CpLbGTI3fEQu
 tQtakAKXKQxi5SgXslxhPIJKL/2mC3vkwMETYrB6NH/3555OzykO6yhe/o3NfebnzkrT9i5yrNF
 DEKf3xSM7ynIn8xM1g/SLkRUo5hrgwyVYFhXN2rKcJ+y31S9H0Kse8qTeZ8XZFfSaL22vhNwcj8
 Na1gL7W3qYSVwdDl1ndoglL9W+ftvOJtugLb9aFv0eOMdqqH/5NacgUiwfv7CspDQdOvGoWN4DA
 ==
X-Received: by 2002:a05:6402:e92:b0:6b7:6c8:70d5 with SMTP id
 4fb4d7f45d1cf-6c3688781bbmr670590a12.3.1797083690429; Sat, 12 Dec 2026
 05:54:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211052803.62722-1-jerrysteve1101@gmail.com>
 <20261211071818.3628433-1-yegorslists@googlemail.com>
 <CADOC9A8aFO7Qo-RdU2HzLpR679R4etrpVq8s_hFJroZU7sOSxg@mail.gmail.com>
In-Reply-To: <CADOC9A8aFO7Qo-RdU2HzLpR679R4etrpVq8s_hFJroZU7sOSxg@mail.gmail.com>
From: yjun <jerrysteve1101@gmail.com>
Date: Sat, 12 Dec 2026 21:54:38 +0800
X-Gm-Features: Aa3M54rVEmOOkGLkPycUHpp3iPVIQQHB_5LdokOCCOxPZ8vK8p1I1wlxJHd2ttc
Message-ID: <CADOC9A_ifaXAdj6VD_soscdSzzZ0CU8zxrmc0E_UJG9hm=AyOw@mail.gmail.com>
To: buildroot@buildroot.org, Yegor Yefremov <yegorslists@googlemail.com>
Subject: [Buildroot] Fwd:  [PATCH] package/fastfetch: new package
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U29ycnksIEkgYWNjaWRlbnRhbGx5IHJlcGxpZWQgb25seSB0byB0aGUgcmV2aWV3ZXIuIFJlc2Vu
ZGluZyB0byB0aGUKbWFpbGluZyBsaXN0LgoKSGkgWWVnb3IsCgpZZWdvciBZZWZyZW1vdiA8eWVn
b3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+IOS6jjIwMjblubQxMuaciDEx5pel5ZGo5LqUIDE1OjE4
5YaZ6YGT77yaCj4KPiBIaSBKdW4sCj4KPiBPbiBGcmksIERlYyAxMSwgMjAyNiBhdCA2OjI4IEFN
IEp1biBZYW4gPGplcnJ5c3RldmUxMTAxQGdtYWlsLmNvbT4gd3JvdGU6Cj4gPgo+ID4gQWxsIGZl
YXR1cmUgbGlicmFyaWVzIChWdWxrYW4sIFdheWxhbmQsIFgxMSwgREJ1cywgc3FsaXRlMywgLi4u
KSBhcmUKPiA+IG9wdGlvbmFsIGFuZCBkbG9wZW4oKS1lZCBhdCBydW50aW1lLCBzbyBubyBhZGRp
dGlvbmFsIGJ1aWxkIG9yIHJ1bnRpbWUKPiA+IGRlcGVuZGVuY2llcyBhcmUgbmVlZGVkLgo+Cj4g
VGhleSBhcmUgZGxvcGVuKCktZWQgYXQgcnVudGltZSwgYnV0IHRoZXkgYXJlIGRldGVjdGVkIGF0
IGJ1aWxkIHRpbWU6Cj4gZmZfbGliX2VuYWJsZSgpIGluIENNYWtlTGlzdHMudHh0IGRvZXMgcGtn
X3NlYXJjaF9tb2R1bGUoKSAvCj4gZmluZF9wYWNrYWdlKCkgZm9yIGVhY2ggb2YgdGhlbSBhbmQg
b25seSBkZWZpbmVzIEZGX0hBVkVfPExJQj4gKGFuZAo+IGFkZHMgdGhlIGluY2x1ZGUgZGlyZWN0
b3JpZXMpIGlmIHRoZSBoZWFkZXJzIGFyZSBmb3VuZCBpbiBzdGFnaW5nLgo+IFNvIHRoZSByZXN1
bHRpbmcgYmluYXJ5IGRlcGVuZHMgb24gd2hpY2ggcGFja2FnZXMgaGFwcGVuIHRvIGJlIGJ1aWx0
Cj4gYmVmb3JlIGZhc3RmZXRjaC4gV2l0aCBhIGNvbmZpZyB0aGF0IGFsc28gZW5hYmxlcyBkYnVz
LCBzcWxpdGUsIHpsaWIsCj4gbGliZHJtLCBlbGZ1dGlscyBhbmQgbHVhLCBmYXN0ZmV0Y2ggd2Fz
IGNvbmZpZ3VyZWQgYmVmb3JlIGFsbCBvZiB0aGVtCj4gYW5kIHJlcG9ydGVkICJMaWJyYXJ5OiBt
aXNzaW5nOiAuLi4iIGZvciBldmVyeSBvbmUuCj4KPiBQbGVhc2UgZWl0aGVyIGFkZCB0aGUgb3B0
aW9uYWwgZGVwZW5kZW5jaWVzIGFuZCBwYXNzIHRoZSBtYXRjaGluZwo+IC1ERU5BQkxFXzxMSUI+
PU9OL09GRiwgb3IgZXhwbGljaXRseSBkaXNhYmxlIHRoZSBvbmVzIHlvdSBkb24ndCB3YW50Cj4g
dG8gc3VwcG9ydCwgZS5nLjoKPgo+IGlmZXEgKCQoQlIyX1BBQ0tBR0VfREJVUykseSkKPiBGQVNU
RkVUQ0hfREVQRU5ERU5DSUVTICs9IGRidXMKPiBGQVNURkVUQ0hfQ09ORl9PUFRTICs9IC1ERU5B
QkxFX0RCVVM9T04KPiBlbHNlCj4gRkFTVEZFVENIX0NPTkZfT1BUUyArPSAtREVOQUJMRV9EQlVT
PU9GRgo+IGVuZGlmCj4KPiBUaGUgc2FtZSBhcHBsaWVzIHRvIEx1YSAoZmluZF9wYWNrYWdlKEx1
YSksIDUuMyAtIDUuNSksIHdoaWNoIGlzIG5vdAo+IHBhcnQgb2YgdGhlIGZmX2xpYl9lbmFibGUo
KSBsaXN0Lgo+Cj4gPiArY29uZmlnIEJSMl9QQUNLQUdFX0ZBU1RGRVRDSAo+ID4gKyAgICAgICBi
b29sICJmYXN0ZmV0Y2giCj4gPiArICAgICAgIGRlcGVuZHMgb24gQlIyX1VTRV9NTVUKPiA+ICsg
ICAgICAgZGVwZW5kcyBvbiBCUjJfVE9PTENIQUlOX0hBU19USFJFQURTCj4gPiArICAgICAgIGRl
cGVuZHMgb24gQlIyX1RPT0xDSEFJTl9HQ0NfQVRfTEVBU1RfMTMKPgoKR290IGl0LCB0aGlzIHdp
bGwgYmUgZml4ZWQgaW4gdjIuCgo+IEkgcmFuIHV0aWxzL3Rlc3QtcGtnIHdpdGggdGhlIGRlZmF1
bHQgdG9vbGNoYWluIGxpc3QuIEl0IGJ1aWxkcyBmaW5lCj4gb24gYm9vdGxpbi1hcm12Ny1nbGli
YywgYnV0IGZhaWxzIG9uIGJvb3RsaW4tYXJtdjUtdWNsaWJjIGFuZAo+IGJvb3RsaW4teDg2LTY0
LW11c2w6Cj4KPiBzcmMvZGV0ZWN0aW9uL2dwdS9ncHVfZHJtLmM6MzQ4OjEyOiBlcnJvcjogdmFy
aWFibGUgJ2dldHBhcmFtJyBoYXMgaW5pdGlhbGl6ZXIgYnV0IGluY29tcGxldGUgdHlwZQo+IHNy
Yy9kZXRlY3Rpb24vZ3B1L2dwdV9kcm0uYzozNTA6MjI6IGVycm9yOiAnTk9VVkVBVV9HRVRQQVJB
TV9GQl9TSVpFJyB1bmRlY2xhcmVkIChmaXJzdCB1c2UgaW4gdGhpcyBmdW5jdGlvbikKPgo+IEJv
dGggdG9vbGNoYWlucyBoYXZlIDUuMTAga2VybmVsIGhlYWRlcnMuIHN0cnVjdCBkcm1fbm91dmVh
dV9nZXRwYXJhbQo+IGFuZCBOT1VWRUFVX0dFVFBBUkFNXyogd2VyZSBvbmx5IGFkZGVkIHRvIHRo
ZSB1YXBpIDxkcm0vbm91dmVhdV9kcm0uaD4KPiBpbiBMaW51eCA2LjYgKGNvbW1pdCA3YTVkNWY5
YzA1ODcgImRybS9ub3V2ZWF1OiBmaXh1cCB0aGUgdWFwaSBoZWFkZXIKPiBmaWxlLiIpLiBncHVf
ZHJtLmMgb25seSBjaGVja3MgX19oYXNfaW5jbHVkZSg8ZHJtL2RybS5oPiksIHNvIGl0Cj4gc2hv
dWxkIGJlIGZpeGVkIHVwc3RyZWFtIChlLmcuIGd1YXJkIHRoZSBub3V2ZWF1IGNvZGUgd2l0aCAj
aWZkZWYKPiBOT1VWRUFVX0dFVFBBUkFNX0ZCX1NJWkUpLiBVbnRpbCB0aGVuLCB0aGUgcGFja2Fn
ZSBuZWVkcwo+IEJSMl9UT09MQ0hBSU5fSEVBREVSU19BVF9MRUFTVF82XzYgKGFsc28gaW4gdGhl
IGNvbW1lbnQpLgo+CgpHb29kIGNhdGNoLCB0aGFua3MgZm9yIHRoZSB0ZXN0LXBrZyBydW4hCgpU
aGlzIGlzIG15IGZpcnN0IGNvbnRyaWJ1dGlvbiB0byBCdWlsZHJvb3QgYW5kIEkgd2Fzbid0IGZh
bWlsaWFyIHdpdGgKdGhlIHRlc3QtcGtnIHdvcmtmbG93IOKAlCBJJ2xsIG1ha2Ugc3VyZSB0byB0
ZXN0IGJlZm9yZSBzdWJtaXR0aW5nIG5leHQKdGltZS4KCiBJJ3ZlIG5vdyBzZW50IGEgZml4IHVw
c3RyZWFtOgpodHRwczovL2dpdGh1Yi5jb20vZmFzdGZldGNoLWNsaS9mYXN0ZmV0Y2gvcHVsbC8y
ODA0LgoKSSdsbCBjYXJyeSB0aGF0IGNvbW1pdCBhcyBhIHBhdGNoIGluIHRoZSBwYWNrYWdlLCBy
YXRoZXIgdGhhbiBhZGRpbmcgYQpCUjJfVE9PTENIQUlOX0hFQURFUlNfQVRfTEVBU1RfNl82IGRl
cGVuZGVuY3kg4oCUIHRoYXQga2VlcHMgdGhlIHBhY2thZ2UKYnVpbGRhYmxlIG9uIG9sZGVyIHRv
b2xjaGFpbnMgd2l0aG91dCByZXN0cmljdGluZyBpdC4gVGhlIHBhdGNoIGNhbgpiZSBkcm9wcGVk
IG9uY2Ugd2UgYnVtcCB0byBhIGZhc3RmZXRjaCByZWxlYXNlIGNvbnRhaW5pbmcgdGhlIGZpeC4K
Cj4gPiArRkFTVEZFVENIX0NPTkZfT1BUUyA9IC1ESU5TVEFMTF9MSUNFTlNFPU9GRgo+Cj4gRU5B
QkxFX0xUTyBkZWZhdWx0cyB0byBPTiwgYW5kIC1mbHRvIGVuZHMgdXAgaW4gdGhlIGNvbXBpbGUg
ZmxhZ3MKPiByZWdhcmRsZXNzIG9mIEJSMl9FTkFCTEVfTFRPLiBQbGVhc2UgYWRkOgo+Cj4gLURF
TkFCTEVfTFRPPSQoaWYgJChCUjJfRU5BQkxFX0xUTyksT04sT0ZGKQo+CgpBZ3JlZWQsIHRoaXMg
d2lsbCBiZSBmaXhlZCBpbiB2Mi4KCj4gQlVJTERfRkxBU0hGRVRDSCBhbHNvIGRlZmF1bHRzIHRv
IE9OIGFuZCBpbnN0YWxscyBhIHNlY29uZCB+MSBNQgo+IGJpbmFyeSwgL3Vzci9iaW4vZmxhc2hm
ZXRjaCAob24gYXJtdjcpLiBJcyB0aGF0IGludGVuZGVkPyBJZiBub3QsCj4gLURCVUlMRF9GTEFT
SEZFVENIPU9GRi4KPgoKTm8sIGZhc3RmZXRjaCBpcyBzdWZmaWNpZW50LgpUaGlzIHdpbGwgYmUg
Zml4ZWQgaW4gdjIuCgo+IFJlZ2FyZHMsCj4gWWVnb3IKPgo+IChSZXZpZXcgZHJhZnRlZCB3aXRo
IGhlbHAgZnJvbSBDbGF1ZGUuKQoKUmVnYXJkcywKSnVuCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290
QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGlu
Zm8vYnVpbGRyb290Cg==
