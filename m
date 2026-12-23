Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBC2606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FmzsV90N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lfXE1+Ga
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFA0240BEF;
	Wed, 23 Dec 2026 22:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sstJoXGFL_QN; Wed, 23 Dec 2026 22:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 46BF940C36
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066749;
	b=dZ2GwqRLV6mAu76jxIywVoYI/eA0j/zpqCJ0QmC3F+0dGSlX4lFdeCUUSzjOSiPXwjy7
	 rddgxnxWjDRo7dwjyukOknlrVRnSzLqREMVgsBQZlRkFfZTklXMIkht74xoQJUXQ4LFgc
	 fx2u1W2OOm+yFQ3Tqk8unoFZ2Anlm5CTmXiihTOrZp+nUBiUMZLkToVO3W1is9kENJYvl
	 9Gyy6VisbeOvh1E4DqSVsxkoOFhkiDE9ioTFiACS8tplt0lTIUUBD/S4TMRm1ImVjnaGr
	 r+kT4R4NDGpsI4iG6Ux72QuqoeX9WntesBJ4n1EsKRqA0h4pBwjzkKIfK/9+/vrJwLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2n/P2M1+cp/YvKweSglIUhj6+3WvZRPivrgkDjJdpdk=;
	b=TNG4SnF8WDmdthMloXyqxf6yapluO+7zOfMdUuKtd3o6CMp69RegPpZlU2jtWgmYTvif
	 VS6pMyx+ABIDmJv36focK8nyOEEnQ3mkKlvwYrk5y5OqfPK1t/dzsDvM1D/w2G0JuscDq
	 QDwU0lRbxpHdnw8eINxtY1a01oIMR00nCso/hLH5DzKyqZBJUTS5VbS35NJE2sv5UwwZV
	 WO8Re/MHoCG90DUpG6NsOqNbkE/pFGVQzlGHT7jBGnZ7tU45pk2nIX6hp/nfbEuR25DLk
	 r/zyJLnJMC7FbdkZCrMFFbY9gt445DRAsilRdrZzZLRnxdxmHxkGreskv32xxUHGGtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066749;
	bh=2n/P2M1+cp/YvKweSglIUhj6+3WvZRPivrgkDjJdpdk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FmzsV90NI5OOIrwyRwRmmiS3Yx1PF8gDJPsMNipVA48YfTbWyya2oh/sJE8ZABX/4
	 OlowNUS6Bp+st54B4KB578b8/9KwRF/Flk68obX7HduDuprJNmyt0UffNyTSr04Hqo
	 +TeT1XhXr680s510JfRfQGPhYpK9S6bV1U3FCWeLmQg94f94l8gNHGOnetHLLEaEoA
	 yQT8TVp62N805oXFc9Danczq9Cf4xbXpmLvW6bWvnLGcY4cQVPb5HwiZiO53n/Mo/m
	 5hDWClCo2ZufgxZzvoIjeV/GRUASi8n/Oy7n/YRhiT9sNiGXgp9ybZj2k+W8u0sfg9
	 UD6ydXhG2nypw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46BF940C36;
	Wed, 23 Dec 2026 22:59:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E25906C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3A6C40124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n4ZJi0prGAtM for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F396D4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=lfXE1+Ga
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F396D4008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIXxSi0TFSE1gVIXxPwmO; Wed, 23 Dec 2026 23:59:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066745; bh=Uazt1Zi9wdjjjXjoHe0atgPK8SZtmSycLB4/05F2IvM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=lfXE1+GaHZ2yEihX0Ge+bVKJuCwrhP39uNv8KGzdLrcYO1AKb3UyHZswUFcjUmEBw
 axs5ePB4IxhNPaYkdjG0zIyXwoi6VpQ4u4lc0y+Av01YKASbj3PG2HjUjMkPkTlsQr
 cJL9PyTZ5OHc705xpOgclTOKzNvX1+waaoKcdo57Pdf1Hxs/+U1St1xrIRSgF+g/9s
 W198fP8ori8OeXwdX0OUyuxRzq39snrXpAGM4E39+AIEvFOXrQNgzeyMY8vS1jmWGz
 wptj30ubqVEwufS/9ixKqQlZgHoZiTg6L3d/LIz68dIxDgriTUURVEPXO0ul5QDGTO
 Bqx08z3TUZkfA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Micka=C3=ABl?= Tansorier <mickael.tansorier@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250422141943.51161-4-mickael.tansorier@smile.fr>
References: <20250422141943.51161-1-mickael.tansorier@smile.fr>
 <20250422141943.51161-4-mickael.tansorier@smile.fr>
Message-ID: <179806674560.962175.14258086240662924871@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPUob10JFA2z/vRz8nRnCxeVlt99ezGQDjQnQV8RbSUBJrYBJWNOz6y5DbCUNBkwpwsFwm0cuJ0H0PwkCL8fKZwvadeqTyK0/NjHcH/7Ebb2GsXloJzH
 vdxd9giE1W5Vksc5A/K42rvh/3UxEUp5IVvQg0tyrF0qUT1x9UXYxATyXbxboJFXvoAuNZ5oeJdFXaep9zLnf4e8USmlpRF313WUyfV97nOM28hBjDGVoTTD
 2wN1+FWlsPMSO8aTxMqel9IGsXCIXY5J/yixdxYSDuo=
Subject: Re: [Buildroot] [PATCH 4/5] package/{minetest,
 luanti}: Rename package minetest to luanti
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlja2HDq2wsCgo+ICtjb25maWcgQlIyX1BBQ0tBR0VfTFVBTlRJCj4gKwlib29sICJsdWFu
dGkiCgpXaXRoIG9ubHkgdGhlIG9sZCBNaW5ldGVzdCBzZXJ2ZXIgc2VsZWN0ZWQgYW5kIG5vIGdh
bWUgZW5hYmxlZCwKb2xkZGVmY29uZmlnIGxlZnQgQlIyX1BBQ0tBR0VfTFVBTlRJIHVuc2V0LiBU
aGlzIGNoYW5nZXMgdGhlIEtjb25maWcKbmFtZXMgZm9yIHRoZSBwYWNrYWdlLCBjbGllbnQsIHNl
cnZlciBhbmQgc291bmQuIFBsZWFzZSBhZGQKQ29uZmlnLmluLmxlZ2FjeSBoYW5kbGluZyBmb3Ig
ZXhpc3RpbmcgZGVmY29uZmlncyBzbyB1c2VycyBhcmUgd2FybmVkCmFib3V0IHRoZSByZW5hbWUg
YW5kIGtlZXAgdGhlaXIgc2VsZWN0aW9uLiBUaGUgbWVudSBodW5rIGFsc28gbmVlZHMKcmViYXNp
bmcgYXJvdW5kIHRoZSBjdXJyZW50IE9wZW5BTCByZXF1aXJlbWVudHMuCgo+ICtMVUFOVElfVkVS
U0lPTiA9IDUuMTEuMAo+ICtMVUFOVElfU09VUkNFID0gbHVhbnRpLSQoTFVBTlRJX1ZFUlNJT04p
LnRhci5neiAjIFJlbW92ZSBhZnRlciByZW5hbWVkIHBhY2thZ2UKClRoZSA1LjExLjAgaGFzaCBw
YXNzZWQuIFdpdGggdGhlIG5ldyBzeW1ib2xzIHNlbGVjdGVkLCB0aGUgeDg2LTY0IGdsaWJjCnNl
cnZlciBidWlsZCBpbnN0YWxsZWQgbHVhbnRpc2VydmVyIGFuZCBhIG1pbmV0ZXN0c2VydmVyIHN5
bWxpbmsuIEkgZGlkCm5vdCBidWlsZCB0aGUgY2xpZW50LiBUaGlzIGFsc28gYnVtcHMgdGhlIGVu
Z2luZSBmcm9tIDUuOS4xLiBDb3VsZCB5b3UKc2VwYXJhdGUgdGhlIHZlcnNpb24gY2hhbmdlIGZy
b20gdGhlIHJlbmFtZT8gdXRpbHMvY2hlY2stcGFja2FnZSBmbGFncwp0aGUgcmVkdW5kYW50IExV
QU5USV9TT1VSQ0UgYXNzaWdubWVudC4gVGhlIG9sZApwYWNrYWdlL21pbmV0ZXN0L21pbmV0ZXN0
Lmhhc2ggaXMgYWxzbyBsZWZ0IGJlaGluZC4gUGxlYXNlIHJlbW92ZSBpdCBhbmQKa2VlcCBpcnIv
TElDRU5TRSBpbiBMVUFOVElfTElDRU5TRV9GSUxFUy4KCkJlc3QgcmVnYXJkcwpHaXVsaW8KX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1h
aWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9v
dC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
