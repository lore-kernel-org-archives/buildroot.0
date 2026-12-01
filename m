Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF41606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mCQQKGvF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89761810E6;
	Tue,  1 Dec 2026 14:51:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2LkagAGYj-T1; Tue,  1 Dec 2026 14:51:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD85480DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136708;
	b=S4JtTRUTtNU3+p6xMKbonaQfYLCuyjJkwtX9qAbcTYwVz1YHmw99KGgZ4OB4rDBrEhrz
	 cI7Sd4LE2Ynpwi3xxK2DvF+EnwpNYECRR1OLwWpxwZ7AO8x+g7qSFbl5suIwkCFMddNwh
	 LFjxQBVOYepVhVo6AOrBpilNMql2Mz31nLoB84uOsFdd19OSzNUrB4G1D7EPnUZAI5I81
	 DOZtc8RI4TIqsPUCRQ7/tFRN1ALka7qOw0CTATC7L0ZhNM2zb6sonVadNVaEff9jp6mbD
	 rZI6sHOS1nLsRpaup/2kFlnp5Y/UwMEeX3serXKeTR3v4v8eLJA9EyOINQEEk1OgFjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=1+bBefPG50Xr47dCPbpFoDMerQQQ5yXccLajBLQY5Us=;
	b=IT9sG6InW3jCRf4AKSrSozqPAZHPaY9uc4AIdlK4ao9Bgx5+Tw6bpVw2KUgsMv5bJDKg
	 DXDBOz/WDGzD7lNfDAP0p13yIRpn5EgrwpYTTx4g0VlAaB6ytxIJ0XTIUIqR1v79BU/iR
	 DAvMigasuGs2mvVM9IhqSKfp9Ggm2isZNrkC+pk/8uiASab7YBUqisYcm0tzx8xlhNkFf
	 VSYU7/1PQYJrHeeER16bUeogllFOsBAPrW6PcHbrqVzu49/7oDiHN9ZHwxmw3GhV565gu
	 lyXzC/DxfVqTZnQRgCTiPbbA2shXF1KKXXmlZ7pkQ5niYBNpEUdlodeLRY9RoQ9NzsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136708;
	bh=1+bBefPG50Xr47dCPbpFoDMerQQQ5yXccLajBLQY5Us=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mCQQKGvFf5yBbmFc1pLSGeaS9kp86n5qolOX37s22zhIii46QEtzhT+LPQ4aqWWe+
	 H+mmLkHtCjjHoTjsTqL0SqT3Npu+rH2XzVECUiwE9WOlSK/h4RHWoILXqy8Q6/YDNG
	 5WwyNMS0TyTxjiOOQIOjlB8Cj+ntcLiatPR0k+QhBjimgUMwekXODXl9khoCcug/Yy
	 uMI3kQLy7L2pKCiV/x/lqmaDwFNiF1bMAwuAjjbe755EHmq+fv6fdI240s22nSuPW8
	 6s0umjEZLPLIqqCD9pgFllwuduW+GUkoBTHQD6/zYh2PfXUPCvMQUUi40/FioJxjDt
	 LB7LdEodBZR/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD85480DE1;
	Tue,  1 Dec 2026 14:51:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D89DD325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BE57240111
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g7Y0ZEJAuhON for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C1E240079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C1E240079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:46 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 9FD082C84DD6;
 Tue, 01 Dec 2026 15:51:44 +0100 (CET)
Message-ID: <55d99395-a9ff-4e28-8d6a-14bbc92f4155@bubu1.eu>
Date: Tue, 1 Dec 2026 15:51:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
 <4fcb1df7-99bd-400c-bf47-4458351355f1@bubu1.eu>
 <6f01b18d-d0d4-47f7-9409-b9312f91c3a5@bubu1.eu>
 <c1dc698f-053c-4afe-a691-cfd2046dbe74@gmx.de>
Content-Language: en-US
In-Reply-To: <c1dc698f-053c-4afe-a691-cfd2046dbe74@gmx.de>
Subject: Re: [Buildroot] [PATCH v2 1/3] package/dracut: security bump to
 version 113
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMS8yNiAxMToxMywgRmlvbmEgS2x1dGUgd3JvdGU6Cj4gQW0gMDEuMTIuMjYgdW0gMDI6
NDggc2NocmllYiBNYXJjdXMgSG9mZm1hbm46Cj4+IE9uIDEyLzEvMjYgMDI6NDEsIE1hcmN1cyBI
b2ZmbWFubiB2aWEgYnVpbGRyb290IHdyb3RlOgoKWy4uLl0KCj4+Pj4gQWRkIHBhdGNoZXMgdG8g
Zml4IHVzZSBvZiBEUkFDVVRfSU5TVEFMTF9QQVRIIFs1XSwgc28gdGhlIHRhcmdldCBQQVRICj4+
Pj4gaXMgY29ycmVjdGx5IHVzZWQgdG8gZmluZCBleGVjdXRhYmxlcyB0byBpbnN0YWxsLgo+Pj4K
Pj4+IMKgRnJvbSB3aGF0IEkgdW5kZXJzdGFuZCB0aGVzZSBkb24ndCBmaXggcHJvYmxlbXMgaW50
cm9kdWNlZCBieSB0aGUgCj4+PiAxMTIgLSDCoD4gMTEzIGJyYW5jaCwgc28gdGhleSBzaG91bGRu
J3QgYmUgcGFydCBvZiB0aGUgdmVyc2lvbiBidW1wLgo+Pgo+PiBzL2JyYW5jaC9idW1wLwo+IE5v
LCB0aGV5IGZpeCBhIHByb2JsZW0gdGhhdCBleGlzdGVkIGJlZm9yZSwgdG9vLiBJZiB5b3UgbWVh
biB0aGV5IHNob3VsZCAKPiBiZSBpbiBhIHNlcGFyYXRlIHBhdGNoIEkgY2FuIGRvIHRoYXQuIElm
IHlvdSBtZWFuIHRoZXkgc2hvdWxkbid0IGJlIAo+IGFkZGVkIGF0IGFsbCBJIGRvdWJ0IHRoZXJl
J3MgbXVjaCBwb2ludCBpbiB1cGRhdGluZyBkcmFjdXQgYmVmb3JlIHYxMTQgCj4gKGFzc3VtaW5n
IHRoZSByZXN0IG9mIG15IGZpeGVzIGdldHMgbWVyZ2VkIHVwc3RyZWFtIGJ5IHRoZW4pLCBpZiBp
dCdzIAo+IGdvaW5nIHRvIGJlIG1vc3RseS1icm9rZW4gYmVmb3JlIGFuZCBhZnRlciBhbnl3YXku
CgpJdCBzaG91bGQgYmUgYSBzZXBhcmF0ZSBwYXRjaCwgc28gaXQgY2FuIGJlIGRlY2lkZWQgaW5k
ZXBlbmRlbnRseSB0byAKd2hpY2ggYnJhbmNoIGl0IHNob3VsZCBiZSBhcHBsaWVkLCBpZiBpdCBz
aG91bGQgYmUgYmFja3BvcnRlZCBhbmQgdG8gCndoaWNoIHJlbGVhc2VzLgoKVGhlIDExMyBidW1w
IGNhbiBiZSBhcHBsaWVkIHRvIG1hc3RlciwgYW5kIHBvc3NpYmx5IGJlIGJhY2twb3J0ZWQgdG8g
CkxUUy4gWW91ciBmaXhlcyBmb3IgYSB3b3JrZmxvdyB0aGF0IG5vYm9keSBjb3VsZCBoYXZlIHVz
ZWQgc28gZmFyIG1ha2UgCm5vIHNlbnNlIHRvIGJhY2twb3J0IHRvIGEgMiB5ZWFyIG9sZCBzdGFi
bGUgcmVsZWFzZSBJTU8uIChPcGluaW9ucyBmcm9tIApvdGhlcnMgbWlnaHQgZGlmZmVyIGFuZCB0
aGF0J3MgZmluZS4gQnV0IHdpdGhvdXQgdGhpcyBiZWluZyBzcGxpdCB3ZSAKY2Fubm90IG1ha2Ug
dGhlIGRlY2lzaW9uIGluZGVwZW5kZW50bHkuKQoKTWFyY3VzCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRy
b290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlz
dGluZm8vYnVpbGRyb290Cg==
