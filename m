Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0D0606A339
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 16:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=shwev5xH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BF0F4053E;
	Tue,  1 Dec 2026 16:29:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R7v45k8MTxg3; Tue,  1 Dec 2026 16:29:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3471540486
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796142598;
	b=QKJuYtkjNq+maPfinXp9JgareSY7Osj9uENjarsBtn4dsnRlGMQ1tR+eH2SEWW6Sxtsx
	 7l1NT9g3DssikTzue608yTA6Cm1v8dY3KJ7lA78g8fu1ec1l0l4C/zYDkJ4E5N/7YJvKE
	 E/PcmCMwKFFpD4fs5YwOeJE9jG/beb8JtDGUZsHwgeVsPRf7a6IHy9f2efbjAP9wxy3KG
	 9cYFa7CD2tTxC1SYaqVx5UJi5L9LF/wTCyCuODaL8Jt6V/xP4BqQVNpV+SgnbIfvDIUJK
	 4iHSyGEA7jkQQwRTze7kaD7Brvc+uMiF9B032bFmVKTMKd9DPySS6p4tfy8cqtCM7oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=fzK0IkjzRpNemK4IGI1i6B5BUT4JiP8PJ0j0suRIA5A=;
	b=VpQ1mDV/jicGcEPvT1og+/IPMO1fFTzRpf9TaRGsvK65btlAyTQyM4PWtKraZHGfxR5i
	 HuadW42Xk4FGDmskaFWCBGKJqXFo2HnOT4/Eq1QcJ/AjVA9N6jFXoso+7EaBq79nN7Tu4
	 Rdsjf7KSI5dKeH6n68fla6DhAVvc+EcpwUnjGV9oF5HS7G7ljBSZd4bGzY1NrHH0M8BOS
	 jHIKQyL60qmiE5W361K2hQ9wuN22S9bgOxsfMmPsut8stuOsd/z8ZIQs6a2HMlVl9KKt9
	 mT/YRSdL6zaqRPfl9s8L50iyN9PmcBO4yLxWKM2G9iNkF67zZ70H2V7aY/zb2eGKpNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796142598;
	bh=fzK0IkjzRpNemK4IGI1i6B5BUT4JiP8PJ0j0suRIA5A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=shwev5xHH/iWRLvDMcOz7+j9DHKiBM4CoqJ9NEiN0gJwNxxwNc8Rbc7b+N1dNV9eq
	 gb9HlVfZXJ7ebPKjhEbgAI0byMWLpRuQs9h5ySa7NVPBQl4ghzWSy8UyZGxHq3f4eL
	 PwIz5IllWpVl+BQLXntiLazRS8p6EaFAOpCVMOsc58GKSrKEuLS3nKP821eRKKggDO
	 52NYRB0tORAstc/jci8JlcC2FUE4PDfe3DT9Ab4/1nHX9aZHI4yCASuYgAhdgOEyRk
	 Ai0LErtg9z9IqM/+cQ9tuabeazKdbZ72McxvIjwKtY+jll5ctiZUehwp03KPETH3dh
	 xaSvz6lkBwR9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3471540486;
	Tue,  1 Dec 2026 16:29:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D027EA0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:29:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B5C1740486
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:29:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VPKby9dI9CE1 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 16:29:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 166D940318
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 166D940318
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 16:29:53 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796142591; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:d18j/004IvGM33ObSS0a8cR3r0Wc
 Kc9B4niyrrYRIQMmbXUMuDsamBHuvIKJWQ8i10dRlAc8Bo9dCVfc28H+b/kbDcHczE8tX+qBuC+
 OSsxL5rC9L7BqCqCbsTq+rgOfPxCSysMWO0gvUhSrKJ7OwLS06vaujIQWxSGcXdMLrHVuAoaMJc
 zFREI8mkjLDJvcHHkF+E7g1nUHb7q6fjCpS+4GrZPTk+COkKI3EiTziIlto2JtZEL1QroI4sOED
 RjB5Xk6VubsP70ZGpYmuSQnC2tJAl0MftEq5dT3yBF0A5CtPsg50tGzaUDSNm86GngXuKYDk+Xh
 Z2nVUkcGQUFm0Q==;
Message-Instance: m=1; h=sha256: dFaOvFzrsrbmMFsr/snekoTAgPwAV1Uj5CQpa38x7hY=:
 jRlTsOu2SfMh87UIWbYewl3BMiVVCrn38IvNs2bED20=, sha512:
 lPuQwpW1utiBbbnub8Zx40FaBhTz429JRKDSYYiMY4Vsbz6GxhrBjUsV3fi+v4GK5MOdSghwtkfXck3rWuxXVA==:
 2gMsiJvudap6ywvsgHRV66fmGX+xyfsPWiO4pGKIMco28Bql//A0MF3soE6BEOt733XlJbIfN1hQYrDEqHNL3g==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MBm1e-1xdtq63sh2-005isR; Tue, 01
 Dec 2026 17:29:51 +0100
Message-ID: <75d94ee0-137a-4270-a510-0345cf7082e8@gmx.de>
Date: Tue, 1 Dec 2026 17:29:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
 <4fcb1df7-99bd-400c-bf47-4458351355f1@bubu1.eu>
 <6f01b18d-d0d4-47f7-9409-b9312f91c3a5@bubu1.eu>
 <c1dc698f-053c-4afe-a691-cfd2046dbe74@gmx.de>
 <55d99395-a9ff-4e28-8d6a-14bbc92f4155@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <55d99395-a9ff-4e28-8d6a-14bbc92f4155@bubu1.eu>
X-Provags-ID: V03:K1:H890NdxzH+htCqHFisuug647QToHb869yoIBidd30TZj2XRMGIL
 ZUXFfJ3+c4rXdwZp7HtmcgFkaCiCSTbeRpv5AeR7GqO20On7nyxs994sXwyJss768bO5lS/
 mMmORh7rC69JQtwdTdblGb4T2B5nP2aTxZDrbodjzGl/kLd/NFz5C9oLEMw/dg4JkEdkj6o
 PIA7NY0K/jWdOmSwhMY3Q==
UI-OutboundReport: notjunk:1;M01:P0:FZvsxFwbELA=;T5tvylYboIFKshm8tByI/LQENAG
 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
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
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gMDEuMTIuMjYgdW0gMTU6NTEgc2NocmllYiBNYXJjdXMgSG9mZm1hbm46Cj4gT24gMTIvMS8y
NiAxMToxMywgRmlvbmEgS2x1dGUgd3JvdGU6Cj4+IEFtIDAxLjEyLjI2IHVtIDAyOjQ4IHNjaHJp
ZWIgTWFyY3VzIEhvZmZtYW5uOgo+Pj4gT24gMTIvMS8yNiAwMjo0MSwgTWFyY3VzIEhvZmZtYW5u
IHZpYSBidWlsZHJvb3Qgd3JvdGU6Cj4gCj4gWy4uLl0KPiAKPj4+Pj4gQWRkIHBhdGNoZXMgdG8g
Zml4IHVzZSBvZiBEUkFDVVRfSU5TVEFMTF9QQVRIIFs1XSwgc28gdGhlIHRhcmdldCBQQVRICj4+
Pj4+IGlzIGNvcnJlY3RseSB1c2VkIHRvIGZpbmQgZXhlY3V0YWJsZXMgdG8gaW5zdGFsbC4KPj4+
Pgo+Pj4+IMKgRnJvbSB3aGF0IEkgdW5kZXJzdGFuZCB0aGVzZSBkb24ndCBmaXggcHJvYmxlbXMg
aW50cm9kdWNlZCBieSB0aGUgCj4+Pj4gMTEyIC0gwqA+IDExMyBicmFuY2gsIHNvIHRoZXkgc2hv
dWxkbid0IGJlIHBhcnQgb2YgdGhlIHZlcnNpb24gYnVtcC4KPj4+Cj4+PiBzL2JyYW5jaC9idW1w
Lwo+PiBObywgdGhleSBmaXggYSBwcm9ibGVtIHRoYXQgZXhpc3RlZCBiZWZvcmUsIHRvby4gSWYg
eW91IG1lYW4gdGhleSAKPj4gc2hvdWxkIGJlIGluIGEgc2VwYXJhdGUgcGF0Y2ggSSBjYW4gZG8g
dGhhdC4gSWYgeW91IG1lYW4gdGhleSAKPj4gc2hvdWxkbid0IGJlIGFkZGVkIGF0IGFsbCBJIGRv
dWJ0IHRoZXJlJ3MgbXVjaCBwb2ludCBpbiB1cGRhdGluZyAKPj4gZHJhY3V0IGJlZm9yZSB2MTE0
IChhc3N1bWluZyB0aGUgcmVzdCBvZiBteSBmaXhlcyBnZXRzIG1lcmdlZCB1cHN0cmVhbSAKPj4g
YnkgdGhlbiksIGlmIGl0J3MgZ29pbmcgdG8gYmUgbW9zdGx5LWJyb2tlbiBiZWZvcmUgYW5kIGFm
dGVyIGFueXdheS4KPiAKPiBJdCBzaG91bGQgYmUgYSBzZXBhcmF0ZSBwYXRjaCwgc28gaXQgY2Fu
IGJlIGRlY2lkZWQgaW5kZXBlbmRlbnRseSB0byAKPiB3aGljaCBicmFuY2ggaXQgc2hvdWxkIGJl
IGFwcGxpZWQsIGlmIGl0IHNob3VsZCBiZSBiYWNrcG9ydGVkIGFuZCB0byAKPiB3aGljaCByZWxl
YXNlcy4KCkkndmUgc2VudCB2MyB3aXRoIHRoYXQgY2hhbmdlLgoKPiBUaGUgMTEzIGJ1bXAgY2Fu
IGJlIGFwcGxpZWQgdG8gbWFzdGVyLCBhbmQgcG9zc2libHkgYmUgYmFja3BvcnRlZCB0byAKPiBM
VFMuIFlvdXIgZml4ZXMgZm9yIGEgd29ya2Zsb3cgdGhhdCBub2JvZHkgY291bGQgaGF2ZSB1c2Vk
IHNvIGZhciBtYWtlIAo+IG5vIHNlbnNlIHRvIGJhY2twb3J0IHRvIGEgMiB5ZWFyIG9sZCBzdGFi
bGUgcmVsZWFzZSBJTU8uIChPcGluaW9ucyBmcm9tIAo+IG90aGVycyBtaWdodCBkaWZmZXIgYW5k
IHRoYXQncyBmaW5lLiBCdXQgd2l0aG91dCB0aGlzIGJlaW5nIHNwbGl0IHdlIAo+IGNhbm5vdCBt
YWtlIHRoZSBkZWNpc2lvbiBpbmRlcGVuZGVudGx5LikKWWVhaCwgSSBhZ3JlZSB3aXRoIHRoYXQu
IFRoYXQncyB3aHkgSSdtIG5vdCB3b3JyaWVkIGFib3V0IHJlZ3Jlc3Npb25zLCAKdGhlcmUncyBu
b3QgbXVjaCB0byBicmVhaywgYW5kIGZvciB0aGUgcGFydCB0aGF0IHdvcmtzIHRlc3QgY292ZXJh
Z2UgaXMgCmFjdHVhbGx5IGdvb2QuIFdoYXQncyBjb25mdXNpbmcgdG8gbWUgaXMgd2h5IERyYWN1
dCB3YXMgb3JpZ2luYWxseSBhZGRlZCAKdG8gQnVpbGRyb290IHRoaXMgd2F5LiBJZiAiYWRkIGxp
c3RlZCBleGVjdXRhYmxlcyBhbmQgbGlicmFyaWVzIHRoZXkgCm5lZWQiIGlzIGFsbCB0aGF0J3Mg
bmVlZGVkLCB0aGVyZSBhcmUgc2ltcGxlciBvcHRpb25zLiA7LSkKCkJlc3QgcmVnYXJkcywKRmlv
bmEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxk
cm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5i
dWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
