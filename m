Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3A9606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ibMtjWP4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=HGQK68fj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4694F607C5;
	Thu, 31 Dec 2026 12:32:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fNPFGNrdQDmq; Thu, 31 Dec 2026 12:32:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5DF9C6071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720338;
	b=hQyvelihEo+u+uI7Ya32TNg894mVa3JzvIeNDe1q8ngo0N7+ualFyT/kemd96j7Wonoz
	 xQTdqdlsU3BF9879fjtVjKxBLgU9A5DcvrRTtDf6eMi1hWjKMTYX3lCxFMlw4NvSeDah6
	 cbR6Mtm2WIhOpGok55JtoTd1g3YYuKHtOBm4YlznHGN/4DRz4YzL+n347Z/QomCEIPJjJ
	 Yy4CcTfw7DcN8s8wjfzCQwLnNwt2YAjdnEo2UJyYq//IldBatswb94/c0InyM0cUwC7EB
	 1CgNPaP2kYRVChq1/D31athRoovoQcT0wBQ7SsI1NApktjCXao+/mDpP80B+yyaRVpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720338;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=utMrYXVaG868L0uLrQIMawdiTMCdJUBw77Kl1Vihtug=;
	b=qxrvrlGLaeRnV2R2WXxwFYhqG9t42aaOhrJDoeitNOgnBGy5QfSoLVsJXztK2o78ZNn5
	 uD02tpPH9dgcglQ63oG6Gxftm9wjLmefxcNQtVbohfrLb4Z5X+6kfv+qWPS7krmH0JO1L
	 BQNRoETeaspa6Bq1xbnW3ux3NO9USPNvzG5kRso8ocCov2P0gnr5ikJvDovjmK2ZQMGSt
	 eTqXZ0fiyd8fCdvE4ts8909k8dYKMim2BiSE33j5WfiwD9kuiI9oQ+QkOC5NeaCnofOrk
	 cO/0H2stuEFBrPGHxG2YKipMW2tPsxmggmo9EY+E60unXZ9UVnh6tOTwrTq3UwXmXKA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798720338;
	bh=utMrYXVaG868L0uLrQIMawdiTMCdJUBw77Kl1Vihtug=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ibMtjWP4vhs1oHRuvDqVt+D3xuFFxZXi4NPCoo6F80JFoRyDwHtR4C8eUSVSc5hrQ
	 tfsw/HC5wVV9SpbJdQFy+V0HaPzFdQ49+F1kalKqD0l9batnOxeOognmR1Uw5GU2aM
	 seqoT0XVEazEYFXpN8BIPPUiiMns2yoJK/JSrdZXKtth/OkMPv4oFQ39W9DAv/dQu/
	 Nun1OzSC84G6GgLnmfe9aZtrXnmIib4o0T8re7ndcBqK5aPq+7fh9/MyIm9RlCxrqb
	 94C1bgrVOeGUbS2+w7gBRhCCBKYk7Ek9sQGeUkA8rfMcytoRt3i4rPt7dQ5fEtESuT
	 DXiTMX4A+GYCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DF9C6071E;
	Thu, 31 Dec 2026 12:32:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0923D2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:32:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EEBA68085A
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:32:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PK6f99yfRG9j for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:32:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BF98F80843
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=HGQK68fj
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BF98F80843
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:32:15 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-33fb4680717so16348271eec.1
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 04:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798720334; x=1799325134;
 darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PhxyalXPVzYwB2dLVAiqnDtWucCgxi3VzimiwgFjNgg=;
 b=HGQK68fjGZTIkE2NlurkomVTz7yl5SGg9tc26ZB5UBgzR2Y1Ya+jKFMxoH0m0QaoT8
 IMISuuqhZzHsIzK2KI2wk7bDeNGtVTolrvUG40joBZUFHd2M69KlCGI9yk+db9rLq2kO
 HhzCRm9Lidad/PaV6g2lLdjpDwevl0PEydJXA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798720334; x=1799325134;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PhxyalXPVzYwB2dLVAiqnDtWucCgxi3VzimiwgFjNgg=;
 b=ukjOuNK4GmssxtzKYMDIfAHgFqRcV79nI17SKoY9kYPUqDUMEWG/HVRRuqNeJYQd5w
 xTSbB1DHRba87nVD2F576eZMbYx5JnWe+wVTKEmyhKYkQpWYOuYgEkAcLupghKjPXYwy
 smfFVG6J/lFGsPZGSAaHRi72fIgIwnSA6hd1NIM4czJBD8SESAlFPC81dEAv2dxUcHJE
 bVWr/TaCWNo2F2i0BubI8WbZQr6DrP7yWQSwOQvRCu/b2Di0/4R3iTkH0KtPXU1mwoM6
 AdI+NgH4o50RORQBQcWt8c0+mqO4dQnJtYhjse3Il83NsTGZO5yFEDp3Z1Of+hku3ySj
 hhPg==
X-Gm-Message-State: AB4q+uGOqjwyuIWDl9t6Eu2oLxk8u90jtt283cbAeozFIPziEIk+XuKh
 QUp6xFLNyoC5ykLYgZdcGWTNOZkRJmjyxYsbkesCzCjT/MCumGk112/2GxiTct/hiZGzIg847LL
 K98MFVf3EXfvcP2YhY9rwLf5YSUul7cgPZPc7dDqo7/gDIjC+KMuPLF8=
X-Gm-Gg: AZFdTZfCqeeG37/lkCJLNPOp6uB+Axb0UHcm24HLNlN5E9vKtl9ZLStjC+huHJElG6B
 1SQVUjMHGPw78fLm3n10C6GDIf3nYkcO46ynq9oD0PoLYblihwZTIshZdiB+hg8guKqHwJGLr2v
 ESGzmcOy+CoEzZ3YlytO7nueoUspVY2SmkLP94qtMhm/rFBTXkG6ti0dGpezYLx5bcIfkncf5uI
 ff8CEXWHo6I5pEACZjBDJWNzQosGvdmn/zWJE9iqLi6/AGBArFIQhHHvT777MBgspU3l4oVkq2I
 EV+Kt0ebqyQsTZIcWntyE/YmX4QzS2Vu3emiJQcmQNP5CiTmPCiLe9PYdNRroxWNTPScKhnK6SQ
 IF84s5DdLqsqiYiVB6UpFFPtXB2ALga4k7/06vOZ9Qa/VHkwnDGuy041WyAo27ZNOVHdMgTwEgT
 9wucRT1bsviB2/xg==
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id
 5a478bee46e88-38d01c2dacamr28334493eec.31.1798720334398; Thu, 31 Dec 2026
 04:32:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-30-michael@amarulasolutions.com>
 <azY4kIkYQYQlaMZI@windsurf>
In-Reply-To: <azY4kIkYQYQlaMZI@windsurf>
From: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Date: Thu, 31 Dec 2026 13:32:02 +0100
X-Gm-Features: Aa3M54qLAtEonXPP3ICjYeN1qntYleoQ0tXjsDNxhx_6nlaICeaJzPBLI7nuGPc
Message-ID: <CAOf5uw=sjfvNnrK6LP_Q=v9sU2Of3_pzyCat8jTK1FsmSe_B=A@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Subject: Re: [Buildroot] [PATCH v3 29/29] sstate-cache: restore package
 build-directory outputs from cache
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGhvbWFzCgpPbiBUaHUsIERlYyAzMSwgMjAyNiBhdCAxOjEz4oCvUE0gVGhvbWFzIFBldGF6
em9uaQo8dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBPbiBXZWQsIERl
YyAzMCwgMjAyNiBhdCAwMTo0ODoyN1BNICswMTAwLCBNaWNoYWVsIFRyaW1hcmNoaSB3cm90ZToK
PiA+IEFkZCBzdXBwb3J0IGZvciA8UEtHPl9TU1RBVEVfQlVJTERfT1VUUFVUUywgYSBsaXN0IG9m
IHBhdGhzIHJlbGF0aXZlIHRvCj4gPiB0aGUgcGFja2FnZSBidWlsZCBkaXJlY3RvcnkgKHdpbGRj
YXJkcyBhbGxvd2VkKSB0aGF0IG11c3QgYmUgcHJlc2VydmVkCj4gPiBpbiB0aGUgY2FjaGUuIFRo
ZXNlIGZpbGVzIGFyZSBjYXB0dXJlZCBpbiBhIGJ1aWxkIG1hbmlmZXN0IHBoYXNlIG9uIGEKPiA+
IGNhY2hlIG1pc3MgYW5kIHJlc3RvcmVkIGF0IC5zdGFtcF9pbnN0YWxsZWQgb24gYSBjYWNoZSBo
aXQsIGFmdGVyIHRoZQo+ID4gZXh0cmFjdCBhbmQgcGF0Y2ggc3RlcHMuCj4gPgo+ID4gVXNlIHRo
aXMgZm9yIFUtQm9vdCB0byBjYWNoZSBnZW5lcmF0ZWQgYXJjaC9hcm0vZHRzLyouZHRiIGZpbGVz
LCB3aGljaAo+ID4gRnJlZXNjYWxlIGkuTVg4TSBFVksgcG9zdC1pbWFnZSBzY3JpcHRzIGV4cGVj
dCBpbiB0aGUgVS1Cb290IGJ1aWxkCj4gPiBkaXJlY3RvcnkgZXZlbiB3aGVuIHRoZSBVLUJvb3Qg
YnVpbGQgaXMgc2tpcHBlZCBvbiBhIGNhY2hlIGhpdC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBN
aWNoYWVsIFRyaW1hcmNoaSA8bWljaGFlbEBhbWFydWxhc29sdXRpb25zLmNvbT4KPgo+IFRoaXMg
bWFkZSBtZSB0aGluayBvZiB0d28gdGhpbmdzOgo+Cj4gMS4gUGFja2FnZXMsIHBvc3QtYnVpbGQg
b3IgcG9zdC1pbWFnZSBzY3JpcHRzIHNob3VsZCBpZGVhbGx5IG5vdCBuZWVkCj4gICAgYWNjZXNz
IHRvIHRoZSBidWlsZCBkaXJlY3Rvcnkgb2Ygb3RoZXIgcGFja2FnZXMuIFNvIGluIHRoZW9yeSwg
d2UKPiAgICBzaG91bGQgYmUgYWJsZSB0byAncm0gLXJmJyB0aGUgYnVpbGQgZGlyZWN0b3J5IG9m
IGEgcGFja2FnZSBhZnRlcgo+ICAgIGl0cyBpbnN0YWxsYXRpb24sIGFuZCBldmVyeXRoaW5nIHNo
b3VsZCBnbyBzbW9vdGhseSBhZnRlcgo+ICAgIHRoYXQuIFdlJ3JlIGNsZWFybHkgbm90IHRoZXJl
IGF0IHRoZSBtb21lbnQuCj4KCkFncmVlZCwgd2UgaGF2ZSBzb21lIGJvYXJkcyB0aGF0IGRvIGl0
LCBzbyB3ZSBkcm9wIHRoaXMgYW5kIHdlIGZpeCB0aGUgYm9hcmRzPwoKPiAyLiBJIGJlbGlldmUg
dGhhdCB3ZSdyZSBtaXNzaW5nIGEgcHJldHR5IGltcG9ydGFudCBjYXNlIGhlcmU6IGJ1aWxkaW5n
Cj4gICAgb2Ygb3V0LW9mLXRyZWUga2VybmVsIG1vZHVsZXMuIFJpZ2h0IG5vdywgYnVpbGRpbmcg
YW55IGV4dGVybmFsCj4gICAga2VybmVsIG1vZHVsZSBuZWVkcyBhY2Nlc3MgdG8gJChMSU5VWF9E
SVIpLiBBbmQgdGhlcmVmb3JlIEkgYmVsaWV2ZQo+ICAgIHRoYXQgd2l0aCB5b3VyIGN1cnJlbnQg
aW1wbGVtZW50YXRpb24gb2Ygc3N0YXRlLCBidWlsZGluZwo+ICAgIG91dC1vZi10cmVlIG1vZHVs
ZXMgZG9lc24ndCB3b3JrIGJlY2F1c2Ugd2UncmUgKG9idmlvdXNseSkgbm90Cj4gICAgcmVzdG9y
aW5nIHRoZSBjb250ZW50cyBvZiBlYWNoIHBhY2thZ2UgYnVpbGQKPiAgICBkaXJlY3RvcnkuIENv
aW5jaWRlbnRhbGx5LCB0aGVyZSB3YXMgYSBkaXNjdXNzaW9uIG9uIGluc3RhbGxpbmcgaW4KPiAg
ICB0aGUgU0RLIHdoYXQncyBuZWVkZWQgdG8gYnVpbGQgb3V0LW9mLXRyZWUgbW9kdWxlcyBhbmQg
dGhhdCB3b3VsZAo+ICAgIHNvbHZlIHRoaXMgcHJvYmxlbSBhcyB3ZWxsLiBTZWUKPiAgICBodHRw
czovL2xvcmUua2VybmVsLm9yZy9idWlsZHJvb3QvMjAyNDExMDQtZmVhdHVyZS1saW51eC1rbW9k
LWJ1aWxkLWZyb20tc3RhZ2luZy1zZGstdjQtMS02OWRkNDdlZGM0YWJAY29sbGlucy5jb20vCj4g
ICAgZm9yIHRoaXMgZGlzY3Vzc2lvbi4KPgoKSSB3aWxsIGNyZWF0ZSBhIHRlc3QgZm9yIGl0IGFu
ZCBjaGVjawpNaWNoYWVsCgo+IFRob21hcwo+IC0tCj4gVGhvbWFzIFBldGF6em9uaSwgY28tb3du
ZXIgYW5kIENFTywgQm9vdGxpbgo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJp
bmcgYW5kIHRyYWluaW5nCj4gaHR0cHM6Ly9ib290bGluLmNvbQoKCgotLSAKTWljaGFlbCBOYXp6
YXJlbm8gVHJpbWFyY2hpCkNvLUZvdW5kZXIgJiBDaGllZiBFeGVjdXRpdmUgT2ZmaWNlcgpNLiAr
MzkgMzQ3IDkxMyAyMTcwCm1pY2hhZWxAYW1hcnVsYXNvbHV0aW9ucy5jb20KX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwoKQW1hcnVsYSBTb2x1dGlvbnMgQlYKSm9vcCBHZWVzaW5r
d2VnIDEyNSwgMTExNCBBQiwgQW1zdGVyZGFtLCBOTApULiArMzEgKDApODUgMTExIDkxNzIKaW5m
b0BhbWFydWxhc29sdXRpb25zLmNvbQp3d3cuYW1hcnVsYXNvbHV0aW9ucy5jb20KX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcg
bGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcv
bWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
