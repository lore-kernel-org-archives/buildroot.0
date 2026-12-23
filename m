Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A930D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MLdjPEQ2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81738605AC;
	Wed, 23 Dec 2026 21:38:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ENjxUHZ0fbFz; Wed, 23 Dec 2026 21:38:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 896F0606FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061932;
	b=RkfwhXi3Y2drmPIUtPtONflCXSe5cEArWxnVrRvF3FJGRkCt7COkM7KKnxOJLCmOktCD
	 M/F7t7UkO2b20JF6wMyjy4uaP11lDW++19Kc2f7na5ljZ08khcHcyXSnmCizXPoOJJRQx
	 ZcUVL5mW7AIQQPboQ25f9NvskjuIZFt/q8ayV38LlFJ02qzOPwoKq4zky0JHG85q8pzq+
	 +4pE9GvQ2peiPCgple2wm5hnMPTTmaMXerPECbVHNRO8b5eA4uLDpw96aqPwcXPkLD/yF
	 HxfB9HIlOWqdbQxm928H+U2MvKY3OYXj9aHlVAAobUrhtoC4i4bB3ciiMdCB4ak00MA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061932;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Date:X-Gm-Features:Message-ID:To:
	 Cc:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+/WPv9HeMPwmHfm7f3hw+Ppd5NDryNhQ55MSMyhoSrc=;
	b=SaNorIchMly0qjpFun57N5Ilp4e3JMfVFeLyHr3V98rmr5bBTuO8THE4Z75vwv8Q22cU
	 iWhS8Ik40YDyk0NPp3CAD4J6YjG6qXKvBfk6bzfFN/HPWyUBSjsM+qZ9u4PQ6aHVz24N4
	 TQwa5c25CurG6WQ7AiRXutMvFpWTJVr81XVSoxny+JD1lUdc42aVifiQM3FNXemqRs/OK
	 cV78xqL2dRNhGt1bmSOivgJekQ47f3w8Sxuox/PyytlG4lsp24mBZoRXGyKu4xjOtAk/z
	 kUttFzMocisVZQyQ+f8P/bDEBt4xEyJS8d6YqBp/v1wBlrep8KecvJx9AsSkxLCpc1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061932;
	bh=+/WPv9HeMPwmHfm7f3hw+Ppd5NDryNhQ55MSMyhoSrc=;
	h=References:In-Reply-To:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MLdjPEQ29P+WXBu1H3M6ohwqV5DePr0KbT4X0jBEKOn86mFZunSKB7i6R5gHSWNN6
	 ROZzE2JPPDTg0URXd9g1vhvfScvqwZB10L1fM96trb+CGjig3I4koXwI+ftjI2BuFj
	 iRiMtGYHsnub9T6IGbYpWidB/JbpF5/oQr1hIaMWBsmnG2iCrh14IkncBbLOK0wEb4
	 gmfciErUn2ERr65oJiXVCAb5deEN7cVhGJnEEHBLk5c9tg3D41ueRFT5Df1XQ5/bfT
	 Ox8CLO3333h+/ipHZEpEb+IRsEzTQktajIHnhgRxhCKuHUZsXbsRpGFNoBMeTr8nyn
	 moIaS6TeQGTNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 896F0606FD;
	Wed, 23 Dec 2026 21:38:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 551F33C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:38:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 47451606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:38:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3pZfEU0afUnq for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EE5CD605AC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EE5CD605AC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:38:49 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c56ac34384bso375903966b.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:38:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798061928; x=1798666728;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AcTQDN1Crk223GIqC0c8Bj5QFbceVaWb2iEtdoBIKg8=;
 b=YUqCdlBrPySPs+0KbEQzT2eVrFlU6v0qmGmGL2vc8X+NFDU65iBzIBkgWUCqQHb7jy
 08dkULfOoK540/S+onsMn4xJMxI4EH76G5qRiXaIartkmotbQkxu+KfTrRsPC16bloMu
 todLpF/KySZXx/MNsqkZRfN3lqdS8WnFhSVy6dnQbptfNmaBtsiCHBXEE8bkKub8VA9p
 6JF2soB9yzkiMI2iQKf/R4OFaPsoxJ/nee0OQDw2qXRqkhNycq+GsTx1CvAmSrmo/QUU
 rpSdkj2ZG9V6TCjN0KH/Ak2ePIvWPLbU6cxSXzkC3Oc+s8FRtYIepTDgeHmFmrzMBYq0
 HoPg==
X-Gm-Message-State: AB4q+uFYzw8O5kW3Kv6TTjjVILWy87wwP2ev2hqDGu089gqaskZCVlhN
 TVLaOIgaEMRhPd2FgncuTlXYWk0ORlFKp4q1j2HLREJl/lcd3/GYKPwxB6tHHYy6s7x2SkctABM
 xQbM90wuNAWrblILfbyPMgv9N0M487ltuc6TI
X-Gm-Gg: AZFdTZcniQGg5JDb4kn3rKWmAg2yxO2HBWEtCfA7sIC6RHjKr+z8auGlTQFJzMmW+nH
 bcacdtRqYsr+DupphJCWT8nAr0FpGqIntYNzvuCU/FU0ZbpcWXuhh/rcw8esUWzWOVSCUO4u3uH
 FpxY015KKHFXNWqy6AjczNtNiL587sgQlPIEwWC2yrrLHDehef0nPJTSYc7XbfP1Q6sNCP9z23m
 v6pEurudTK07c+2E8squnguwIpv/vkeL96YQ5XnMNjzCHmTFqh2A2J27bfs0kfZHiLAISZKtcC7
 G9PEsrkJfu17ltJWVYa5H6k2wJzhhUAn4SJsCBKKskGnAqSSEy/vG6ULooFwde4/WjE/SZOiHxR
 OH6msdj2OnvQPKCSyLKMfaZB2YinSuGsEC5Cxnz6tkEFACuRk4N2XQCjozyg=
X-Received: by 2002:a17:907:d405:b0:c55:90dd:4ab9 with SMTP id
 a640c23a62f3a-c59ea5fc976mr473732166b.5.1798061927292; Wed, 23 Dec 2026
 13:38:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <33e9260818543ee5c66989598ef06487597f4d06.1798058051.git.giulio.benetti@benettiengineering.com>
In-Reply-To: <33e9260818543ee5c66989598ef06487597f4d06.1798058051.git.giulio.benetti@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:39:38 +0100
X-Gm-Features: Aa3M54q0BYM2D52TzJctnRo43GfmnxRlvga8RTDfX6nGLMNQArvQ_ibEjKyOTCk
Message-ID: <CAGm1_kvDDHvHNYzdkoA5Hg976OFuxDQX_BC6ojz5+01ZpzQtQg@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 09/10] package/ustream-ssl: require
 libopenssl for the OpenSSL backend
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgOTozNeKAr1BNIEdpdWxpbyBCZW5ldHRpCjxnaXVsaW8u
YmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3cm90ZToKPgo+IFRoZSBPcGVuU1NMIGJh
Y2tlbmQgY2FsbHMgU1NMX2dldDFfcGVlcl9jZXJ0aWZpY2F0ZSgpIGFuZCBTU0xfdHJhY2UoKSwK
PiBuZWl0aGVyIG9mIHdoaWNoIGlzIGF2YWlsYWJsZSB3aXRoIExpYnJlU1NMLgo+Cj4gUmVxdWly
ZSBsaWJvcGVuc3NsIGFuZCBpdHMgdHJhY2luZyBzdXBwb3J0IHdoZW4gdXNpbmcgdGhpcyBiYWNr
ZW5kLgo+IExlYXZlIHRoZSBjaG9pY2Ugb2YgT3BlblNTTCBwcm92aWRlciB1bnJlc3RyaWN0ZWQg
d2l0aCBtYmVkVExTLgo+Cj4gRml4ZXM6Cj4gaHR0cHM6Ly9hdXRvYnVpbGQuYnVpbGRyb290Lm9y
Zy9yZXN1bHRzLzg3MDE1ZWRkYTY4OTYyNmEwMTZhMDM3Y2QxNjYwNWJiZWQ2NjRmMWMKPgo+IEZp
eGVzOiBlMTA1MGEzYTUwODggKCJwYWNrYWdlL3VzdHJlYW0tc3NsOiBidW1wIHZlcnNpb24iKQo+
IFNpZ25lZC1vZmYtYnk6IEdpdWxpbyBCZW5ldHRpIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5n
aW5lZXJpbmcuY29tPgoKUmV2aWV3ZWQtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0c0Bn
b29nbGVtYWlsLmNvbT4KCj4gLS0tCj4gIHBhY2thZ2UvdXN0cmVhbS1zc2wvQ29uZmlnLmluIHwg
MyArKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+
Cj4gZGlmZiAtLWdpdCBhL3BhY2thZ2UvdXN0cmVhbS1zc2wvQ29uZmlnLmluIGIvcGFja2FnZS91
c3RyZWFtLXNzbC9Db25maWcuaW4KPiBpbmRleCA2ZmM1NGYzYmVmLi4xZTRmZTU1OGY3IDEwMDY0
NAo+IC0tLSBhL3BhY2thZ2UvdXN0cmVhbS1zc2wvQ29uZmlnLmluCj4gKysrIGIvcGFja2FnZS91
c3RyZWFtLXNzbC9Db25maWcuaW4KPiBAQCAtNCw3ICs0LDggQEAgY29uZmlnIEJSMl9QQUNLQUdF
X1VTVFJFQU1fU1NMCj4gICAgICAgICBkZXBlbmRzIG9uIEJSMl9UT09MQ0hBSU5fSEFTX1NZTkNf
NCAjIGxpYnVib3ggLT4ganNvbi1jCj4gICAgICAgICBzZWxlY3QgQlIyX1BBQ0tBR0VfTElCVUJP
WAo+ICAgICAgICAgc2VsZWN0IEJSMl9QQUNLQUdFX09QRU5TU0wgaWYgIUJSMl9QQUNLQUdFX01C
RURUTFMKPiAtICAgICAgIHNlbGVjdCBCUjJfUEFDS0FHRV9MSUJPUEVOU1NMX0VOQUJMRV9TU0xf
VFJBQ0UgaWYgQlIyX1BBQ0tBR0VfTElCT1BFTlNTTAo+ICsgICAgICAgc2VsZWN0IEJSMl9QQUNL
QUdFX09QRU5TU0xfRk9SQ0VfTElCT1BFTlNTTCBpZiAhQlIyX1BBQ0tBR0VfTUJFRFRMUwo+ICsg
ICAgICAgc2VsZWN0IEJSMl9QQUNLQUdFX0xJQk9QRU5TU0xfRU5BQkxFX1NTTF9UUkFDRSBpZiAh
QlIyX1BBQ0tBR0VfTUJFRFRMUwo+ICAgICAgICAgaGVscAo+ICAgICAgICAgICB1c3RyZWFtIFNT
TCB3cmFwcGVyCj4KPiAtLQo+IDIuNDcuMwo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KPiBidWlsZHJvb3QgbWFpbGluZyBsaXN0Cj4gYnVpbGRyb290
QGJ1aWxkcm9vdC5vcmcKPiBodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0
aW5mby9idWlsZHJvb3QKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRw
czovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
