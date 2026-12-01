Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA6E606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 10:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i8ae6HXn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=fkevqXcA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B136A80F68;
	Tue,  1 Dec 2026 10:41:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YAzT1EPVcu6d; Tue,  1 Dec 2026 10:41:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7A5D80F1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796121719;
	b=fPpoWr3HcP/e/9vko+Eqp0HwPW/8ZZraZhr8RaZA3fDXxEXbjA1QwjvzuHGeBTDycnaz
	 lVys4hDY9T/W4tBwNE4Mo0XukaDZEIoiHWpm/iesLpGn6bk+RePrHKbnSY1OXqDQjPa7o
	 u6TCdf3InG775IbO/x1ZUlDA/gqmiuBs049CywNYpC/ef1Dy5gkZzpxjexOHTPX89c1Fp
	 cdtKZYPeUZ2KYxpsk7T8H1qH0dwxf8T6cLN1Ky25BE78XULL4sccYsv/rm1ib59LRn7KE
	 aIfDrDmMVyxOlf/HYsWLAE/KQHML0AEd+Rdg5ibY+vofU3u7LeR2yJZKlFpYt2VCDQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796121719;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Fs4JYNMHkc0E0YPhrO+ItLl2wDtHZlEd6iYwkJeqg4g=;
	b=fgb8ZdtnNP2Oo2aaaBYx9UQ7Bb/Mp7dZCKxFbh1BaqF0N/qnmA2ZW+QiCBZPB+LzC2y3
	 GjXpBT+7sPh1QBxLUxyF8L4ZSfJjh7zRcsonZdbfpuVCOi8t4sv8VsJIL/G/pShZ2b8hI
	 685GKWzgBlgiJDrQEXfbKK+F60PQ+TWpEqu/kVDX28l5V8VBpgYQefKzUMA8/WXWj5u8m
	 ZMjlINgZQhjD0Ok8tfW4a4ylzi9qYfufKEvNLVWfwtO9Xm4iQ9Ve1z5Jx2Qdpxq+zouPA
	 X1BRqZuOlWv32779uszJNR/b5ub/6IPKmgOhYOK6XGvQgc2DL23Wrj1w/QSeHRjZwig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796121718;
	bh=Fs4JYNMHkc0E0YPhrO+ItLl2wDtHZlEd6iYwkJeqg4g=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i8ae6HXn+EcMhbVjESA0HstaiB0AI2Am0SuhUeXsKuv6fwlgmOaD+x/P2vG+1GqHY
	 rh4z9f4p2OyGeL3hDIFeZVxGus94xY+is16xzteHd7RapagnBHEIvnRqAmWWlo16cv
	 N8E4oy/AUW0AnQHWXdDUgT5pwunIffDgSdXWdWro09Ja0K4ozkn+wy2EQu8GrzskW2
	 O59QCpOY1ZNy2nD1WYL5UjGUiUXIksq2y6dsGuq97CYMZ4xEH34R64k3Dcx/eq1aTq
	 8kKrwICIeO2lN6kwKpubemW1QM4Pk302kie2nbrr5OSd3p/0C/BYMbKZywD9ASc/nU
	 hgJKr5ZabpEaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7A5D80F1B;
	Tue,  1 Dec 2026 10:41:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2993CA0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:41:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 121EF407A4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:41:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uyEAzCpeBXx2 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 10:41:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B403C406E4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fkevqXcA
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B403C406E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:41:55 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6bc48670259so328921a12.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 02:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796121713; x=1796726513; darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=P0g2KWOgld0DhEF0I2T8DRaSZCpCcFgPRJGU6M708BU=;
 b=fkevqXcAffFhDuZWTt8bTDu6FcD9iKzlkswQaW7aJzFHPlBDxhuKO1YUjKVCRPcywc
 b8Oln2Qq/PN7hWo5mfaua2cKvqvL/Kkbw16G6tWIVoevy+/SnqFVYACLSJMtm7eHl9PB
 08J6aiXV4ofBNDez36d7gen/QxAPkQHO2iuwyGt5HyjdgMgpr9ApTmfjX9Jzdjz/DH18
 oiVE0/GIJXquecYg/xmCOS1WlJWUeA9g/uDWSDI8jxpUHnLPFbSfH7hVHwTx512UaD0A
 FvQL51GgRLO1639sfZpUPXA6GosMJZTCyQN607okdpWsF/E8dLwlknKyyptetW6rogi3
 C1Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796121713; x=1796726513;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=P0g2KWOgld0DhEF0I2T8DRaSZCpCcFgPRJGU6M708BU=;
 b=k9c0yFyiHdBziqayeVqyGrSAYEU3ogAlDgf6da6+oBxyUIKfMq/Zvesp4U7VNBKYSl
 J0DDrKJIiBboQBAX7hoY58mNvtkhy/xSM8sV1XrAuWQZCZnMfvE9PmBTMlKPoYtuGYPL
 xn7s77LxRr0kMYYVQejXzezaTG6026CuN5D5D2DFfVFhWLm8Fq/DydT+fsVxSvJI+7pS
 Kuvp8SdPtcvhgdA/GTq8t2x9qIoyvUVTv0et3wIienwEBCuT3X9yEICyf2mDc49FL4OV
 twJqHTCLtWNsQHhVBrbXwHlB5ah9/rdirBWtKnX+uhuKR6wJey1drXGUBg2QQZmsF7pH
 bg6g==
X-Gm-Message-State: APuU4Z+FlpvFb4SY5ZEgKfPQgIYOVizUC5llfByVyhDjqYPmbZRvaEJC
 J38SAl7xSUOXA65elz03EXrBGFIu4bubw/NRgQzI04ykG/tSDrlUdDFVM/4jAphxg1S/r18Y66I
 PT7cp5r7fvHc407A7SqFlX4F67V8Y2YaUOajP
X-Gm-Gg: AZFdTZfIugnmxMEPPoWesVFo3D+siXBLecbjxL1s66h2utZhQH33HdGhvoIL4rREVkj
 W2uHv9O89l1nhseq//4PBacusRaPpkfdu79lb/LlWgfO+6941e9IC5tX0o5OCmiNerwFL6jPzEc
 WcAddvoAbPxtreWAJ0ZkLhaOLVNQkduXiHeIV5cKPAKvcn9yZPDHJcXSffD8qNbV7fpBHUxNNBw
 QUONzjlb+0HaBOCF3TJQ9Zg8yYhaZ18D+z8aRc/tTPSvjEjpIQg+8FYoeToc8CC6/pkNqWr3UYD
 JxZ1NSyEWUe8wFb5iNv0+4lBrPd5OIqLSZv5bKezfoy0ALw3Y6Ho1NqFul0xM7U+TAsRdu55P1O
 ncactR7iEnnwsJydLb3wCB7Dt/Q+ZW16iUkQdNg==
X-Received: by 2002:a05:6402:360d:b0:6bb:b38b:5295 with SMTP id
 4fb4d7f45d1cf-6bbb38b5458mr6062554a12.11.1796121713018; Tue, 01 Dec 2026
 02:41:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201103759.175573-1-mf@go-sys.de>
In-Reply-To: <20261201103759.175573-1-mf@go-sys.de>
From: Yegor Yefremov <yegorslists@googlemail.com>
Date: Tue, 1 Dec 2026 11:42:31 +0100
X-Gm-Features: Aa3M54pCEUOOQ0vnN5Vqna0v_3dvTM7Yq7kgHX0u5RlILUsTpZUd-vkUCwxUINw
Message-ID: <CAGm1_kt94253552RwUGynAia+0ub_GiAWku15HOG4SWN_YNn8g@mail.gmail.com>
To: Michael Fischer <mf@go-sys.de>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH v2 1/1] package/json-c: fix memory leak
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxMTozOOKAr0FNIE1pY2hhZWwgRmlzY2hlciB2aWEgYnVp
bGRyb290CjxidWlsZHJvb3RAYnVpbGRyb290Lm9yZz4gd3JvdGU6Cj4KPiBqc29uLWMgMC4xOSBy
ZXdyb3RlIGpzb25fb2JqZWN0X3B1dCgpIHRvIGZyZWUgbmVzdGVkIG9iamVjdHMKPiBpdGVyYXRp
dmVseSBpbnN0ZWFkIG9mIHJlY3Vyc2l2ZWx5LiBUaGUgZmluYWwgcmVsZWFzZSBvZiBldmVyeQo+
IG5vbi1lbXB0eSBvYmplY3QvYXJyYXkgZW5kZWQgdXAgaW5zaWRlIGFuIGFzc2VydCgpOgo+Cj4g
ICAgIGFzc2VydChfanNvbl9vYmplY3RfcHV0X21heWJlX2ZyZWUoanNvLCAxKSA9PSAwKTsKPgo+
IEJ1aWxkcm9vdCBidWlsZHMganNvbi1jIHdpdGggQ01BS0VfQlVJTERfVFlQRT1SZWxlYXNlLCBp
LmUuIHdpdGgKPiAtRE5ERUJVRywgc28gdGhlIGV4cHJlc3Npb24gaXMgbmV2ZXIgZXZhbHVhdGVk
IGFuZCBldmVyeSBub24tZW1wdHkKPiBvYmplY3Qgb3IgYXJyYXkgaXMgbGVha2VkIG9uIGpzb25f
b2JqZWN0X3B1dCgpLgo+Cj4gQmFja3BvcnQgdGhlIHVwc3RyZWFtIGZpeCwgd2hpY2ggbW92ZXMg
dGhlIGNhbGwgb3V0IG9mIHRoZSBhc3NlcnQoKS4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
RmlzY2hlciA8bWZAZ28tc3lzLmRlPgoKUmV2aWV3ZWQtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdv
cnNsaXN0c0Bnb29nbGVtYWlsLmNvbT4KCj4gLS0tCj4gQ2hhbmdlcyB2MSAtPiB2MjoKPiAgIC0g
cmVwbGFjZSB0aGUgY3VzdG9tIGZpeCBieSBhIGJhY2twb3J0IG9mIHRoZSB1cHN0cmVhbSBjb21t
aXQKPiAgIC0gcmV3b3JkIHRoZSBjb21taXQgbWVzc2FnZQo+IC0tLQo+ICAuLi50cy1vdXRzaWRl
LWFzc2VydC1pbi1qc29uX29iamVjdF9wdXQucGF0Y2ggfCAzNiArKysrKysrKysrKysrKysrKysr
Cj4gIDEgZmlsZSBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspCj4gIGNyZWF0ZSBtb2RlIDEwMDY0
NCBwYWNrYWdlL2pzb24tYy8wMDAxLWZyZWUtb2JqZWN0cy1vdXRzaWRlLWFzc2VydC1pbi1qc29u
X29iamVjdF9wdXQucGF0Y2gKPgo+IGRpZmYgLS1naXQgYS9wYWNrYWdlL2pzb24tYy8wMDAxLWZy
ZWUtb2JqZWN0cy1vdXRzaWRlLWFzc2VydC1pbi1qc29uX29iamVjdF9wdXQucGF0Y2ggYi9wYWNr
YWdlL2pzb24tYy8wMDAxLWZyZWUtb2JqZWN0cy1vdXRzaWRlLWFzc2VydC1pbi1qc29uX29iamVj
dF9wdXQucGF0Y2gKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAuLjk4
ZDY3NTk1ZGMKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvcGFja2FnZS9qc29uLWMvMDAwMS1mcmVl
LW9iamVjdHMtb3V0c2lkZS1hc3NlcnQtaW4tanNvbl9vYmplY3RfcHV0LnBhdGNoCj4gQEAgLTAs
MCArMSwzNiBAQAo+ICtGcm9tIGYyOTFmYTgxYzZmMjFkOTI1ZWE3NzFhOGNjYTU5N2Y1ODg2MzA5
Y2MgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCj4gK0Zyb206IEphdmlkIEtoYW4gPGR4Ymphdmlk
QGdtYWlsLmNvbT4KPiArRGF0ZTogVHVlLCAzMCBKdW4gMjAyNiAxODo1NDowNiArMDUzMAo+ICtT
dWJqZWN0OiBbUEFUQ0hdIGZyZWUgb2JqZWN0cyBvdXRzaWRlIGFzc2VydCgpIGluIGpzb25fb2Jq
ZWN0X3B1dAo+ICsKPiArVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNvbS9qc29uLWMvanNvbi1j
L2NvbW1pdC9mMjkxZmE4MWM2ZjIxZDkyNWVhNzcxYThjY2E1OTdmNTg4NjMwOWNjCj4gK1NpZ25l
ZC1vZmYtYnk6IE1pY2hhZWwgRmlzY2hlciA8bWZAZ28tc3lzLmRlPgo+ICstLS0KPiArIGpzb25f
b2JqZWN0LmMgfCA3ICsrKysrKy0KPiArIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKPiArCj4gK2RpZmYgLS1naXQgYS9qc29uX29iamVjdC5jIGIvanNvbl9v
YmplY3QuYwo+ICtpbmRleCAwYTYxOTY3Li5iYmRjODg4IDEwMDY0NAo+ICstLS0gYS9qc29uX29i
amVjdC5jCj4gKysrKyBiL2pzb25fb2JqZWN0LmMKPiArQEAgLTQzNSwxMSArNDM1LDE2IEBAIGlu
dCBqc29uX29iamVjdF9wdXQoc3RydWN0IGpzb25fb2JqZWN0ICpqc28pCj4gKyAgICAgICAgICAg
ICAgIC8vIEFsbCBzbG90cyBhcmUgY2xlYXJlZCwgbm93IHBvcCBiYWNrIHVwIHRvIHRoZSBwYXJl
bnQKPiArICAgICAgICAgICAgICAgewo+ICsgICAgICAgICAgICAgICAgICAgICAgIGpzb25fb2Jq
ZWN0ICpwYXJlbnQgPSBqc28tPl9kZWxldGVfcGFyZW50Owo+ICsrICAgICAgICAgICAgICAgICAg
ICAgIGludCByYzsKPiArICAgICAgICAgICAgICAgICAgICAgICAvLyBqc28gaXMgYSBjaGlsZCB0
aGF0J3MgYWxyZWFkeSBiZWVuIGRldGFjaGVkIGZyb20gaXRzIHBhcmVudAo+ICsgICAgICAgICAg
ICAgICAgICAgICAgIC8vIHNvIHdlIG5lZWQgdG8gYWN0dWFsbHkgZnJlZSBpdCBub3cKPiArICAg
ICAgICAgICAgICAgICAgICAgICBhc3NlcnQoanNvLT5fcmVmX2NvdW50ID09IDApOwo+ICsgICAg
ICAgICAgICAgICAgICAgICAgIGpzby0+X3JlZl9jb3VudCsrOyAgIC8vIFdlJ3JlIHRoZSBleGNs
dXNpdmUgb3duZXIgb2YganNvLCBub24tYXRvbWljIGFkZCBpcyBvay4KPiArLSAgICAgICAgICAg
ICAgICAgICAgICBhc3NlcnQoX2pzb25fb2JqZWN0X3B1dF9tYXliZV9mcmVlKGpzbywgMSkgPT0g
MCk7Cj4gKysgICAgICAgICAgICAgICAgICAgICAgLy8gTm90ZTogdGhlIGNhbGwgbXVzdCBub3Qg
YmUgaW5zaWRlIGFzc2VydCgpLCBvciBpdCBnZXRzCj4gKysgICAgICAgICAgICAgICAgICAgICAg
Ly8gY29tcGlsZWQgb3V0IHdoZW4gTkRFQlVHIGlzIGRlZmluZWQgYW5kIHRoZSBtZW1vcnkgbGVh
a3MuCj4gKysgICAgICAgICAgICAgICAgICAgICAgcmMgPSBfanNvbl9vYmplY3RfcHV0X21heWJl
X2ZyZWUoanNvLCAxKTsKPiArKyAgICAgICAgICAgICAgICAgICAgICBhc3NlcnQocmMgPT0gMCk7
Cj4gKysgICAgICAgICAgICAgICAgICAgICAgKHZvaWQpcmM7Cj4gKyAgICAgICAgICAgICAgICAg
ICAgICAganNvID0gcGFyZW50Owo+ICsgICAgICAgICAgICAgICAgICAgICAgIC8vIGl0ZXJhdGlv
biB3aWxsIGJlIHJlc2V0IGF0IHRoZSB0b3Agb2YgdGhlIGxvb3AKPiArICAgICAgICAgICAgICAg
fQo+ICstLQo+ICsyLjUzLjAKPiArCj4gLS0KPiAyLjUzLjAKPgo+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gYnVpbGRyb290IG1haWxpbmcgbGlzdAo+
IGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCj4gaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21h
aWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9v
dC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRy
b290Cg==
