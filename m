Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0143A606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 10:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cfEcgskO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFDFE606EB;
	Sat, 12 Dec 2026 10:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nslWtMe0QGP5; Sat, 12 Dec 2026 10:50:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D30046064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797072612;
	b=l7ve0bAEuxHSEwzLxDBqSODUp9VfnjLqUDDw5iGsAbI4CW5+xzBG+hPBm1klTqofaTj5
	 x++1kpCTFILSqqsTl2K8HBs7CGA8I/kCYlwIoDq+M6vyKBTp+qQV7DoUF4eJSfZUgNrwM
	 cW/autKiGbgU6arSxFQ98EugKFB9dhyJKmdGHrXa3Gq86Zu9D0P9Ovn2v7w5NV24JHcF7
	 7vtWBS0UXwnInV02gaRW1Vt/4WS2SKLYbCiLWM7kMAcRqYlyjlm9lHzn6G+id2QF+u4Zo
	 GOOifhBMnzl1p8FJUnmNw0etxdnHCzpcVH61iPdJloDhvXptdijz73xQQdF850Q3sBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797072612;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XREnIVy5k4btIfXwPGVo/dZR5txRq7947DkEapwGqCY=;
	b=jyu8Nju4py0rwgTvoqiWc3l9DAwrQQCcIJwt7Mgs9Lpphk/oLLTzBlqBiSnjxL6aP4vT
	 +e659tKLLo0nyzxl5awuHll31foUV5GYccfzUiCE57Iihn5bbgZQiAv2N54zPtYVWF4B6
	 uTC44XEl5hVTPVAoZXDfpf26V0Wjn7nuNkBRnvVC8vCeDNfKt6aeLaRRRqD0HbSGnZWrf
	 EQl+Cb1UldQEWnHbxOfC9DYqpJD76nGGIOfMSMan8I0oRvX3kUSsf1cZ3kduZq5fnUBoo
	 d+Vb8VsnF5EVepekIC7sZyPpyPwdaiL5C5bz3p1Rz4KdelaFtFliDjOEkOabBRXrO6g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797072612;
	bh=XREnIVy5k4btIfXwPGVo/dZR5txRq7947DkEapwGqCY=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cfEcgskOTIufBZNELheCeUzpy08kIRFBOic/VxjCU8Shwn21el3lhywXdZnU9Sts3
	 60y7OuYbbGW05fN7vMyl28SrLjdHhf4A8QEJF2doa8Go2QbLIupNTfRahN5LAIi/Kl
	 M/+q24wuaitdfPNBhwD1GW+DnAy63UuHOt0eLceQwQJfxsX81QIEsnovR0+ffbmlWM
	 g49jUZA6BWLu2GLJm/WnaQBLmDczauCNtIth5wc8sFyPMd/qoTu6mucScI3jLozKTF
	 50XiIxIJmM+45d3i+5SnqoirmALzPrfVv/gOX51OCjmTOMl3QS1ysFxccLbBtQTDEw
	 +58EWDsCY74zA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D30046064A;
	Sat, 12 Dec 2026 10:50:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EADA36A
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 10:50:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C54940BFE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 10:50:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSyL3rxLOK9w for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 10:50:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B00BB40BF9
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B00BB40BF9
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 10:50:07 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc368896a1so1481945e9.0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 02:50:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797072606; x=1797677406;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TSYdvqTj4cgpoqhKY79F0/BS0MjjRRQrmQ1N70y/zTI=;
 b=e4Z6azUGktd66rg+/tSJy80lMQkVTJwQWqZUF0j6bU6PW2Vznjn1/l3yTb1y3BBbTr
 TiR0EnV350MzuryKMXxutyLlTNLsJCl3l6H9NsH1rYLIZ2y0UOsG6PZfadFlk5uRrO+i
 ziY+4jJKSTguHtDSayIJb63xG2jF+hpEmsxUoyOciDWrN8vWmYq75euV6xiDTk/fmip1
 bdIo+dUhxjvsLwxDIsQHqcoBa3xAYiut/c3uO0sgCmOenDobwQP+P2NSrQEHjuuTieAV
 +2JwdP4qVOM9whR9QjN8kRWbYDSLFe0G3DpCTuScOGKXrjkfAPy/BmbR9OZRDXmpCa2c
 BsPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErESh/+YFpamwc/9c5A1cGvH4kPx0jOWh6vfwbqmNnd1TfplYm/VhJJqM144/3pYeXuq5H3TONwZRlg=@buildroot.org
X-Gm-Message-State: APuU4Z9HnAk3Y0sndwE9t1AyS5Ji9bxVfM+ihXiYbGlf2j3kHtwwXVuS
 sXZth6la5tHjuQnVDgAAcpG8xm+8j7/Hlyt0MY2q12N68NqPmE5cK9DrFZi7t0aXCbg=
X-Gm-Gg: AZFdTZfQ1dRuVAFsihmpvlQ8i3clIakYF1ZvfGKyOttq0c8p4TXEUGUA1ExfhQRRRcY
 GzwtyZ9aCvpcTFa1q3XY93rxjRgebnyEBt53gcWlmvUNicC/06GWypB6L9XkkRspypTKiU16/mL
 R5qiw14xhl8VoLW7/oZCXEmnnE8xkUqy4dsqEEjqWDGsw7EB4uKKAh3r0shIX0B6RE5buVmksyp
 /GoxTqhUGoCLHROP/Xv66KAdYRauzbwfuPYs0RKQUoFzvE/b6AVtj+/BITyLVK8l7nJB94hioI0
 Z9VNxzjNyUr6F/+N8THoyvzeMUZFjW7t0dyjzxz+iw3XdGpp3Q7jq1b3LKJj5yGqC/u8BLKwxz3
 nhlbhhjgqbbe8bw8qdWr6Y7oO5t66xdLD653dLfcgjBELbeqV8i/qRKKG2kI7BXk2O19u7eaH2i
 3Kfo9tUdpwS8/2sbmzqy/x55xuyIZZb1tJ9VvTS/Q1oirf76pQn9mMU0oVxMsCqKCssZhqmiwl+
 c9JKWAvBigTp616MS+pPLYJjpnwGd7j7cB1eZ87w4rkCW9V1ZfFTMpI2UgKJjdIZaezak3+rCfO
 I/KGA6D2Ptgy40mve8Nof85p5//yH9UhIMjcHlM17VY=
X-Received: by 2002:a05:600c:8107:b0:4bb:872a:f500 with SMTP id
 5b1f17b1804b1-4bc34cb7196mr23462515e9.3.1797072606024; 
 Sat, 12 Dec 2026 02:50:06 -0800 (PST)
Received: from arch ([79.132.229.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3661sm11869891f8f.20.2026.12.12.02.50.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 02:50:05 -0800 (PST)
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Thomas Perale <thomas.perale@mind.be>,
 Arnout Vandecappelle <arnout@rnout.be>, buildroot@buildroot.org,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, titouan.christophe@mind.be
Date: Sat, 12 Dec 2026 11:50:03 +0100
Message-ID: <20261212105004.27437-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e44949ab-9248-4011-a282-897a94f89f18@bootlin.com>
References: <e44949ab-9248-4011-a282-897a94f89f18@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [git commit] {linux,
 linux-headers}: split hash file in before and from 6.17
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gS8O2cnksCgpTb3JyeSBmb3IgdGhlIGxhdGUgcmVzcG9uc2UuCgpJbiByZXBseSBvZjoK
PiBPbiAyLzIvMjYgMTg6NDMsIEFybm91dCBWYW5kZWNhcHBlbGxlIHZpYSBidWlsZHJvb3Qgd3Jv
dGU6Cj4gPiBjb21taXQ6IGh0dHBzOi8vZ2l0LmJ1aWxkcm9vdC5uZXQvYnVpbGRyb290L2NvbW1p
dC8/aWQ9MGUzZGRjOWRjODVlMjljZDAwMzM4Y2M3OWVhNGJlMWQ2MzRhNzViYQo+ID4gYnJhbmNo
OiBodHRwczovL2dpdC5idWlsZHJvb3QubmV0L2J1aWxkcm9vdC9jb21taXQvP2lkPXJlZnMvaGVh
ZHMvbWFzdGVyCj4gPiA+IEluIGxpbnV4IDYuMTcsIHRoZSBsaWNlbnNlIGZpbGUgTElDRU5TRVMv
cHJlZmVycmVkL0dQTC0yLjAgd2FzIG1vZGlmaWVkLgo+ID4gQXMgYSByZXN1bHQsIGFsc28gaXRz
IGhhc2ggY2hhbmdlZCwgYW5kIHRoZSBoYXNoIHdhcyBkdWx5IHVwZGF0ZWQgaW4KPiA+IGNvbW1p
dCBkNmMwZjAwMTViNGQ0NjljYjhlNGU1OTBlNDRlMjIxZDg2NjA0MjRjLiBPZiBjb3Vyc2UsIHRo
aXMgaXMgb25seQo+ID4gdmFsaWQgZm9yIGtlcm5lbCB2ZXJzaW9ucyBmcm9tIDYuMTcgLSBidXQg
YXQgdGhlIHRpbWUsIHdlIG9ubHkgc2V0Cj4gPiBMSU5VWF9MSUNFTlNFX0ZJTEVTIGZvciB0aGUg
bGF0ZXN0IGtlcm5lbCB2ZXJzaW9uLCBub3QgZm9yIGFueSBvdGhlcgo+ID4ga2VybmVsIHZlcnNp
b25zLgo+ID4gPiBTaW5jZSBjb21taXQgMzA1YTJkOTE3MzFmYWRlNDVmMzVjMjU5Y2IwMTJiZGYx
N2U4ZGJlYiwgd2UgYWxzbyBzZXQKPiA+IExJTlVYX0xJQ0VOU0VfRklMRVMgZm9yIGFsbCBvdGhl
ciB2ZXJzaW9ucywgaW5jbHVkaW5nIGUuZy4gdGhlIENJUAo+ID4gdmVyc2lvbnMuIFNpbWlsYXJs
eSwgd2Ugbm93IHNldCBMSUNFTlNFX0ZJTEVTIGZvciBhbGwgbGludXgtaGVhZGVycwo+ID4gdmVy
c2lvbnMuIFRodXMsIHRoZSBoYXNoIGNoZWNrIG9mIHRoZSBsaWNlbnNlIGZpbGUgZmFpbHMgZm9y
IGFsbCBvbGRlcgo+ID4ga2VybmVsIHZlcnNpb25zLgo+ID4gPiBGaXggdGhpcyBieSBzcGxpdHRp
bmcgdGhlIGhhc2ggZmlsZSBpbiB0d28gaGFzaCBmaWxlczogYmVmb3JlLTYuMTcgYW5kCj4gPiBm
cm9tLTYuMTcuIFdlIGtlZXAganVzdCB0d28gaGFzaCBmaWxlIHJhdGhlciB0aGFuIGEgc2VwYXJh
dGUgb25lIGZvcgo+ID4gZWFjaCB2ZXJzaW9uIHRvIGxpbWl0IHRoZSBudW1iZXIgb2YgZmlsZXMg
dGhhdCBuZWVkIHRvIGJlIHVwZGF0ZWQgd2hlbgo+ID4gYnVtcGluZyBrZXJuZWwgdmVyc2lvbnMu
IENyZWF0ZSBzeW1saW5rcyBmb3IgYWxsIHRoZSBDSVAgdmVyc2lvbiBpbgo+ID4gbGludXggYW5k
IGZvciBhbGwgc3VwcG9ydGVkIHZlcnNpb25zIGluIGxpbnV4LWhlYWRlcnMuCj4gPiA+IEluY2x1
ZGUgdGhlIENJUCB2ZXJzaW9ucyBhcyB3ZWxsIGZvciBsaW51eC1oZWFkZXJzLiBUaGV5IGFyZSB1
c2VkIHdoZW4KPiA+IHRoZSBrZXJuZWwgaXMgc2V0IHRvIHRoZSBDSVAgdmVyc2lvbiBhbmQgbGlu
dXgtaGVhZGVycyB0bwo+ID4gc2FtZS1hcy1rZXJuZWwuCj4gCj4gSGVsbG8sCj4gCj4gQ2FuIHlv
dSBiYWNrcG9ydCB0aGlzIHBhdGNoIHRvIHRoZSBMVFMgYnJhbmNoPwo+IEkgdGhpbmsgcGVvcGxl
IHVzaW5nIHRoZSBMVFMgYnJhbmNoIHdpbGwgdXBkYXRlIHRoZWlyIExpbnV4IHRvIHZlcnNpb24g
bmV3ZXIgdGhhbiA2LjE3LiBXaXRob3V0IGl0IEkgYW0gZmFjaW5nIGEgaGFzaCBjaGVjayBlcnJv
ci4KCk9rIG5vIHByb2JsZW0sIHRoaXMgaXMgZ29ubmEgYmUgcGFydCBvZiAyMDI1LjAyIGFmdGVy
IHRoZSAyMDI1LjAyLjIwIHJlbGVhc2UuCgpXaGlsZSBJIGNhbiB1bmRlcnN0YW5kIHRoaXMgY2Fu
IGJlIGFubm95aW5nIHRvIHBhdGNoIG9uIHRvcCBvZiB5b3VyIEJ1aWxkcm9vdAp0cmVlIGFuZCB5
b3UgbWlnaHQgcnVuIGludG8gbWVyZ2UgY29uZmxpY3QsIGtlcm5lbCBuZXdlciB0aGFuIDYuMTIg
YXJlIHN0aWxsCm5vdCBzdXBwb3J0ZWQgaW4gMjAyNS4wMi54IHNvIHdlIHdvbid0IGJhY2twb3J0
IGZpeGVzIGZvciBwYWNrYWdlcyB0aGF0IGZhaWwgdG8KYnVpbGQgb24ga2VybmVscyA+Ni4xMi4K
ClRoZSBuZXcgMjAyNy4wMiBMVFMgaXMgZ29ubmEgYmUgb3V0IGluIH4zbW9udGguCgpCZXN0IHJl
Z2FyZHMsClBFUkFMRSBUaG9tYXMKCj4gCj4gVGhhbmtzLgo+IAo+IFJlZ2FyZHMsCj4gLS0gCj4g
S8O2cnkgTWFpbmNlbnQsIEJvb3RsaW4KPiBFbWJlZGRlZCBMaW51eCBhbmQga2VybmVsIGVuZ2lu
ZWVyaW5nCj4gaHR0cHM6Ly9ib290bGluLmNvbQo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCj4gYnVpbGRyb290IG1haWxpbmcgbGlzdAo+IGJ1aWxk
cm9vdEBidWlsZHJvb3Qub3JnCj4gaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4v
bGlzdGluZm8vYnVpbGRyb290CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
