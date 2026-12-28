Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCFB606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 17:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sTEYCEEY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4cjWAOs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9947440603;
	Mon, 28 Dec 2026 17:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wRSDiozvx0OE; Mon, 28 Dec 2026 17:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9847340401
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798480238;
	b=pUt9xDKSzj2WjnJva0pscl/xcdDH0daNmpaUVwQLLq3QkKeLEUzOJUDOtq1WHwiO/jme
	 KLHQM7lURbYzUEzfcxDDrYAwn+i+P1QdyGa7n8i0KFqJLPuLZmYMw6bXYeNZ0ucxNu5ce
	 WGoZhLKQMh3WzpPReGJk8tNEqVo0Y6U8kDft7Oq7fid2pAL6xbkrjpcPlaD+KG9fuiPUL
	 jMA4MPae6pnJ+IHpvE3SAnJF/V4zOjIP0ZAqaM+iuFvS2PNSJsEnIcnQsszYf7aQXgfdK
	 +xq+Pb3NEupTrvQWd1lcki+jNdxkJ8lSrZRdXlm+Ig+552iHn4I9s0LqGRLfKcztSlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798480238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XKs4hPcu963qv5Tl7lF5X97LLlyoHQj50DQb5Fj0300=;
	b=qob8wD/wHmmB7YdKu45dzJsCSGJMhPAWb1pdK68mNMoMdVfaIQHxcZguSSHq9sSX/b84
	 sz92nwlaVW+7gMEfyjU3+dS9dLiT1XSvhfkUCHYUKUHEXo244rI1+6EEzlLDWQ0Y16m6H
	 oJZRBfwH4/VvPubYNjQ9rKrr9PMVb3VpIq8d0dvE6KKFaDADjLPc5Sddt2pxr8ClKoxJ5
	 f8H4ppDOcUyyj7Hk7v+A1pC+fouN/viV53ln+n9LeFGA3U/yhEpGQG+JCXj9zE7XWmtFt
	 T0hzDuw5/c8J/ClYg6d0VNicAh71/wIEGoowaoC/994OXegdwKZa2eIJpUj4ZsVc8BQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798480238;
	bh=XKs4hPcu963qv5Tl7lF5X97LLlyoHQj50DQb5Fj0300=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sTEYCEEY6YJwrrFvEa7kF8VECCnAE6t22GOS8y8I/a/GLtAe9ja3fKB24THyPvrWr
	 rkjrkYprhsd+uEyk1CvSAt+CJQNibMmmMSvMfP9qcyVMosExqXk6peh7XBmNYnONBI
	 ZbY6TkNH3CdF6/kiD/fSz3SOqW1DycqZnCF4hTMiVAZEMpzH9z+bH2j+6ykLR5H/Tp
	 apF74v+kZHgyYIQ+FN3FvcVDAO+58cYNC2QqJjFsBRmpwXQMyp6DQ2XXIiKdZ9qDSK
	 aadck6Vn+rEwjMoW1kC2AQ1XXM/ehomLD6PHN+ZxDqY/BekSkmzunCscafBMWTHhnZ
	 izbdFF2hOPn/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9847340401;
	Mon, 28 Dec 2026 17:50:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63D691A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:50:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5584A605D3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oMhN5eLcqPce for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 17:50:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 28AFF6068D
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=william.sherrer1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=e4cjWAOs
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 28AFF6068D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 17:48:18 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f775b08c86so30774195ad.0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798480098; x=1799084898; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YMaynxjUaibbkeQrXv4yaA24Q7x5cA001PanqlnW+2A=;
 b=e4cjWAOsJEsGmYFcx6rn2tUVndDkQ4kG0rg6nuzEa0IU9iSXmMtSufaAxh6k7uY5oF
 +GOToQ8YOOsRpAXFCXmTK+cPvt+SYgr79ZHLJoYqVme+hFFlKsWf1cRebfaq40NYKYDa
 gDD1jgi0gUmLtPbhJ/RDud0BjJh9YAwNaXet2TRc7zvng1AkIoA/0Zt9EjEeQDNxtUZo
 DDXlGV6XU4GE2nW+7idPPd4IW+CQceesQItVawaaVZKFE8FhHEHLdDFDcaUbfAj2P0m0
 Ox/doAGFtN0CRHVPm4+Hzl0dBrK/TH+gr1bhpQFOBOrg/rsnApmLs7tXKwlGjbmAQqBx
 t0gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798480098; x=1799084898;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YMaynxjUaibbkeQrXv4yaA24Q7x5cA001PanqlnW+2A=;
 b=NZEnanjW+VegjfItQP/hSXFFwulFgBs40m5G3AhKa5kURRJU2wwNLeEE3puj+EbMoH
 WP9uJKnELcUr7nq8AIRL+6QwviUue1F+jpBsTnpsgbORR8sDOUjEWlzPRomT5uTbRlmL
 NgIFwAX5W6KOl62r/YLhjh48fqwAFLTHYQq6+UJ1eFS7QLImmOmalTJlp46LfMYItgU0
 PoiRSc588iBoXTCsz6unNjwlXCzDP1c3GlI/uf0mBHhLHIu9RHGSdC3tnyBhgWPr8fsG
 sZxZS/r8ddukrJsTqFzB+WbApsDpuOifOGT2Y9ufVSDHEhuwMvqV0kRLC/ThScA0GNo2
 cd+Q==
X-Gm-Message-State: AB4q+uFQox6lL4V0uICfEzhpYOtQnUPGDd6RMTbculK/KMdKnKyIjLxu
 J22kVhk0UBw/YVWMvdlju8efYsjzpufm9JY9ZdvmasbEiFMmFikyuU5Xlu6v2R7Yoy+qvI1rnV/
 KwdE6mFU7ZLNUXJMiS/ccXHPNBZ75Yvh1cvsV
X-Gm-Gg: AZFdTZeKK+SaX5Ahgz/MtM2K5Jn3eSPc13lTkeswTeNcBzmbT9+ZYVox07bC5ha5QsT
 Ypea/YSLFlotS3ozNIfgyL+XfwVcNqylQ5w5pwz4JB4YVssBk5kW7RrYfVeXuUcuPUqSAN5OX1Y
 wN6KhFVXTGgA9//SncLnutDkGWNbs5fw8i2iPfCkk2qR1zv6Zw1CFWwXXofN8JHRMBAN/oH5//R
 ng7ltYZtsVaBQHqRK2xNCwvmgVTue1hhDioSfhNaGvCbEtoaHvEXa+iyFAIkL5Zfvc39I2jnnlO
 X2wVQlBhQtXYGIX0gDUqf86yW+WEaxNDQlPHj4MaZS9tRKPLMuKS7dICK+rJUrjhpLvtYeLzPI+
 4Qb2+RFnx+CfhK7Na2esS1wUqba/18wA6kHk5Z4eAne25v2sCOrRjemSQESe5+X5wpcEdAlP6np
 P9PXxfaTX5N514uFtk
X-Received: by 2002:a17:902:ce90:b0:2f7:22e3:cdf6 with SMTP id
 d9443c01a7336-2f772395bd7mr161854565ad.35.1798480097948; Mon, 28 Dec 2026
 09:48:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260312173714.1428063-1-william.sherrer1@gmail.com>
 <20261222225403.1491307-1-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261222225403.1491307-1-giulio.benetti@benettiengineering.com>
From: Will <william.sherrer1@gmail.com>
Date: Mon, 28 Dec 2026 12:48:04 -0500
X-Gm-Features: Aa3M54o4YxjZjBSHmTO-SATfF9wriXQgVnA6L4iR8ohfBJpEG2zKIQYIO-FgGfA
Message-ID: <CAAbgDwo286xG1Q8u2fO6=rpeSPHFoK0vRib0-8f5aXTwmyN7Pw@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-cargo.mk: add option to
 vendor crates offline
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2l1bGlvLAoKVGhhbmsgeW91IGZvciB0aGUgY2FyZWZ1bCByZXZpZXcuIEkgcmVhbGx5IGFw
cHJlY2lhdGUgdGhlIGZlZWRiYWNrLgoKT24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgNTo1NOKAr1BN
IEdpdWxpbyBCZW5ldHRpCjxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tPiB3
cm90ZToKCj4gT05MSU5FIGlzbid0IGRlZmluZWQgYW55d2hlcmUgaW4gQnVpbGRyb290LCBzbyB0
aGlzIGNvbmRpdGlvbiBpcyBuZXZlcgo+IHRydWUgYW5kIC1yIGlzIG5ldmVyIHBhc3NlZC4gSG93
IGRpZCB5b3Ugc2V0IGl0PwoKSXQncyBhIGN1c3RvbSBvcHRpb24gaW4gYW4gZXh0ZXJuYWwgdHJl
ZS4gSSBtaXNzZWQgdGhhdCBpdCBpcyBub3QKYXZhaWxhYmxlIHVwc3RyZWFtLgoKPiA+ICBjYXJn
byB2ZW5kb3IgXAo+ID4gKyAgICAiJHtyZXNwZWN0X3NvdXJjZX0iIFwKPiA+ICAgICAgLS1tYW5p
ZmVzdC1wYXRoICIke21hbmlmZXN0fSIgXAo+Cj4gYW5kIHRoaXMgYnJlYWtzIGFsbCB0aGUgY2Fy
Z28gZG93bmxvYWRzOiB3aGVuIC1yIGlzbid0IGdpdmVuLAo+ICIke3Jlc3BlY3Rfc291cmNlfSIg
aXMgYW4gZW1wdHkgc3RyaW5nLCBhbmQgY2FyZ28gdGFrZXMgaXQgYXMgdGhlCj4gW3BhdGhdIHBv
c2l0aW9uYWwgYXJndW1lbnQuCgpZb3UgYXJlIHJpZ2h0LiBUaGF0IGlzIG15IG1pc3Rha2UuIEkg
dGVzdGVkIHdpdGggdGhlIG9wdGlvbiBlbmFibGVkIGluCmFuIG9mZmxpbmUgZW52aXJvbm1lbnQu
Cgo+IEFib3V0IHRoZSBhcHByb2FjaCBpdHNlbGY6IGNhcmdvIHZlbmRvciBpZ25vcmVzIFtzb3Vy
Y2VdIHJlcGxhY2VtZW50Cj4gdW5sZXNzIC0tcmVzcGVjdC1zb3VyY2UtY29uZmlnIGlzIGdpdmVu
LCBzbyB0aGUgZmxhZyBpcyBuZWVkZWQsIGJ1dAo+IHRoZW4gdGhlIGNvbmZpZyBmaWxlIG11c3Qg
YmUgc29tZXdoZXJlIGNhcmdvIHJlYWRzIGl0Lgo+IHN1cHBvcnQvZG93bmxvYWQvY2FyZ28tcG9z
dC1wcm9jZXNzIHJ1bnMgY2FyZ28gdmVuZG9yIGluIHRoZSB0ZW1wb3JhcnkKPiBkb3dubG9hZCBk
aXJlY3RvcnksIHdpdGggQ0FSR09fSE9NRT0kKEJSMl9ETF9ESVIpL2JyLWNhcmdvLWhvbWUsIHNv
Cj4gdGhlIG5hdHVyYWwgcGxhY2UgaXMgJChCUjJfRExfRElSKS9ici1jYXJnby1ob21lL2NvbmZp
Zy50b21sLCBub3QKPiBvdXRwdXQvYnVpbGQvLmNhcmdvLyBhcyB0aGUgZG9jdW1lbnRhdGlvbiBw
YXRjaCBzYXlzLiBQbGVhc2UgZGVzY3JpYmUKPiBob3cgeW91IHRlc3RlZCBpdC4KCkkgc3BlbnQg
c29tZSB0aW1lIHJldmlld2luZyBob3cgYmVzdCB0byBhcHBseSBhIHYyLCBhbmQgSSBiZWxpZXZl
CnRoZXJlIGlzIGEgYmV0dGVyIHNvbHV0aW9uLgpJIGFtIHNlbmRpbmcgYSB2MiB0aGF0IGRvZXMg
bm90IG5lZWQgYSBjb25maWcgZmlsZS4gSXQgYWRkcyBhCkJSMl9DQVJHT19NSVJST1Igb3B0aW9u
IGluCmBCdWlsZCBvcHRpb25zYCAtPiBgTWlycm9ycyBhbmQgRG93bmxvYWQgbG9jYXRpb25zYC4g
SSdtIG1vZGVsbGluZyBpdApvbiBCUjJfR09QUk9YWS4KSXQgaXMgZW1wdHkgYnkgZGVmYXVsdCwg
c28gbm90aGluZyBjaGFuZ2VzIGZvciBleGlzdGluZyB1c2VycyBvbgptYXN0ZXIuIFdoZW4gaXQg
aXMgc2V0LApjYXJnby1wb3N0LXByb2Nlc3MgcGFzc2VzIGAtLXJlc3BlY3Qtc291cmNlLWNvbmZp
Z2AgIGFuZCB0aGUgbWlycm9yIFVSTCB0bwpjYXJnbyB2ZW5kb3IuCgpJIHRlc3RlZCB2MSB3aXRo
IG15IGV4dGVybmFsIHRyZWUsIHdoaWNoIGlzIHdoeSBJIGRpZG4ndCBzZWUgZWl0aGVyCnByb2Js
ZW0uIEkgdGVzdGVkIHYyIG9uIGEgY2xlYW4gY2xvbmUgb2YgbWFzdGVyLCB3aXRoCkJSMl9CQUNL
VVBfU0lURT0iIjoKCiAgLSByaXBncmVwLXNvdXJjZSB3aXRob3V0IGEgbWlycm9yOiBoYXNoIG1h
dGNoZXMKICAtIHJpcGdyZXAtc291cmNlIHdpdGggYSBwdWJsaWMgc3BhcnNlIG1pcnJvcjogc2Ft
ZSBoYXNoCiAgLSByaXBncmVwLXNvdXJjZSBvbiBhbiBvZmZsaW5lIG5ldHdvcmsgd2l0aCBvdXIg
UGFuYW1heCBtaXJyb3I6CiAgICBzYW1lIGhhc2gKCgo+ICAtIENjOiBvZiB0aGUgaW5mcmEgbWFp
bnRhaW5lcnMgaXMgbWlzc2luZyAoc2VlCj4gICAgdXRpbHMvZ2V0LWRldmVsb3BlcnMpCgpnZXQt
ZGV2ZWxvcGVycyBkaWRuJ3QgbGlzdCBhbnlvbmUgZm9yIHRoZXNlIGZpbGVzLCBzbyBJIG9ubHkg
Q0MnZCB5b3UKaGVyZSBhbmQgaW4gdjIuClBsZWFzZSBsZXQgbWUga25vdyBpZiBJIHNob3VsZCBh
ZGQgc29tZW9uZSB0byB0aGlzIHRocmVhZC4KClRoZSB3aGl0ZXNwYWNlIGFuZCB0eXBvcyBhcmUg
Z29uZSBpbiB2MiBhcyB3ZWxsLgoKQmVzdCBSZWdhcmRzLApXaWxsaWFtCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QK
YnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxt
YW4vbGlzdGluZm8vYnVpbGRyb290Cg==
