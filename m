Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3724606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 15:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TZgnfz+J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZYrgEMH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB5C8821EC;
	Wed, 16 Dec 2026 15:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkEp0rtKeqIN; Wed, 16 Dec 2026 15:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE6F1821ED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433567;
	b=lDjqdvRM3j2UCypIcHuS04OKi9bqLTQ4bVJtyuMeMukQ+MLJy0Y7Xiv73aoDNgablsjo
	 5qE38JaRngbBDq04BA/TPgzUUfU2cJsW0JG7iLHTgAV+Vlh88VDeeK40r6phOZjhWFNnF
	 Azcd0fH/PHIkkozmBzUyiT0s8gLUa63SxnwzjjS6/GsqtY2sbpX/5RxK/C9LjYdJR8OTj
	 35aP0ox8EVzxcAT0Mn8J8MBZ43Aghu6NieY5l9JQLlGulUraO83kxdwWv6rnr1isLXyR5
	 /rDhBTuKu/of44QR2WT5+3dreHcz0EXPa2ygUhDkT9ol+nvQJp2d8PeqdraOn9Fu5oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VsVxVCu1AsexFGKKbqLvD3dY/LkXuGFSsdIOhCqfE+I=;
	b=BUYDpHxIl+5lMlG441SokP98Ts/vMbFBelvHK9ZfmQ8Q1DuzZo30j/0doP4EQ05W5AN2
	 d1obULjO/2Awvdyfri9UiRjqDBSgDkK5JRMtdgNAqXIJu/kAHeTBBlmdDtoKARxDJ2Mk1
	 AFipkaDnB0hbiE366KfijV4jemwfY0hYcaAbgDs29a82Xs1jDNWWqcD4GaLvKRRvER/h9
	 GfSC03ZuTlA8D+bAGFLhRWUikD97UszQtU6X1HCNq87C2Qk/cGDjXWD2XUciE9AGhmA0e
	 MZgHHlKkhp8SSUgMf2m139/5IyoNshVJ/+VmLdoMNmu0Ni/OlWs8hCeunzudMI0u6qQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797433567;
	bh=VsVxVCu1AsexFGKKbqLvD3dY/LkXuGFSsdIOhCqfE+I=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TZgnfz+JE+ZeRR0XoTzTelixjbrOVQHtKaLzo5mQBTiKTiDOnGb6OVFBmk9/U/2ld
	 oPk4m7/TUpJUxeuY+p6LnZlt0VAKeHtPsw+Xt1ncIV0uhiQ7MgDa6oWXuQQR1do9Jf
	 wLu75wRUAUOCsXZrbH73YEo6E2p9rrHTMWrfae9k9XrhP1W3UvzhQy6MgFq6PObBUm
	 TrAQFl6jwHyFJgldEczi1HOAGB4+kfywlyJxR39Jav0JPWOpmrCWCJBm8sq5eoc02f
	 b7fwQnhitzfsH8KsmDuUnR7jMRTjAaBcOPB80KrO+kghCPVaO2JeFvyj0dh1hneYVg
	 UK275xqkJGhVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE6F1821ED;
	Wed, 16 Dec 2026 15:06:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 01F7325C
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EF77C60909
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:06:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sAT1H2EQQ2Jr for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 15:06:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0085560A92
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=KZYrgEMH
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0085560A92
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:06:04 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so332553666b.3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 07:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797433562; x=1798038362; darn=buildroot.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JcnMrMwpWlUKih36oQnOp9q4hhpzQSAOieN+Me9vuGw=;
 b=KZYrgEMHEzVbB+7LD8FuA+2s2jtOqXIdFKG3SEMXtdwpBgwoihH5SnbtAYaRuxX3RV
 c4mViy584fEU6ano81YjtLskVc0YvBcPpialvGBxOBEmNmsf1uHPI9Qcif1Ig6d09Xcr
 ZX3F7VO2kPxBed4usUbFO5esoTtXredln097vVhNlcREMVFd8vGjrh06pOygpTDDGP/h
 Z27raxUORXyc3KkssXICqkmZckr1OplMFFRYBpnn6YLewqhAYQcr8+3upW4kuRl1CDmi
 OMz2KGTGPMlcCb7wehgcCXMzrooLow43RD2mKEBTa7RLgohPCGXLGvAQp9fBm9/w9veo
 YMiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433562; x=1798038362;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JcnMrMwpWlUKih36oQnOp9q4hhpzQSAOieN+Me9vuGw=;
 b=i5EJma8jA0Sxz3R3T1syvjAcEFXAoG6fgesCK/UNnLzgdBBpRRhGbxzr9CWm4Uurhq
 MAoRgM4qjXqTQf+Bg1SV/URtHu8oxCRbwNiVNb0S0AommxTi6WflW4JfJHhtXByDY0q8
 fkWzz3D479me7681tdh+kMmWAKUOfIC63st23oEo2Suv900vVPvOV7i6KpSp8f0sieKx
 9tgVP87HaETsiNvqhdbtfHc2S6Bxw5hIbK/TvapOvhQExxoQs6vvEZfnkWuWXdN2TH2p
 VHL+ZFSKGpz5qZIMyrtM3yqTOkepqiH7w1k/+kJNa8hYqRbSbrHg8queLRk37VTMKla7
 OYKg==
X-Gm-Message-State: AB4q+uGcOgIwn13HRh6ZvZXfI6tClzRlXVsP7YVKKv5cYpCcqVkkbuVZ
 4F0jEvmzwdJiE4MxzupZbMpISh9k+pK0qrCGiPu2BM+BJU2HpmBDzxaa6TBfR+FDdpD6vCnNzMl
 p8Xheq+r8OiFPvBxoFgwA5tYmtVm5JufhIVDJhtPRy1x8
X-Gm-Gg: AZFdTZfMY2qE20sL8/EwQHzUqBaTV1fo/E5W+KaTLc4z9hFaiXa0LOHzS18uSNQAnUH
 n+AoZnvikadRk4mRROFeDn0BXlcS062xjCRUyE853biyWYEH5Q5tuvq8Dr2+BUCIGHB4Vr3cnB8
 PS61oY2czMQDqgIay4HeO6FgRgs25MFgmLwNhpLVc7ReKoL/0ZlZHadSrWNUJnsE7NiFepu64dv
 AZ1wHeXqpb3xOCDUzrKdkOM2Nn6NJikA+6e4QRFIsBzuhyDGn7Yx/bZwNOvPF4pVQG7aYUol4SL
 K49OCsSgG65k5O4xz0DUk9Ro0JxP5FEbN28wPmUkcsl9eBMSfNHyzB7CR5v8ln+VipXU8N9BhjH
 tP1rFxEcXBnJIlDC1gs0bp45M4mbW/iVAhR5aH1IWwYqPac1cvuPofpTO8SC42twsVVJi0PJ2Os
 QekOhOTO7I15t+9bWswOmp
X-Received: by 2002:a17:907:d89:b0:c55:8fff:b92b with SMTP id
 a640c23a62f3a-c56751ec74cmr216142266b.37.1797433562179; Wed, 16 Dec 2026
 07:06:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214133352.420489-1-jerrysteve1101@gmail.com>
 <20261215132124.3660889-1-yegorslists@googlemail.com>
In-Reply-To: <20261215132124.3660889-1-yegorslists@googlemail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Wed, 16 Dec 2026 23:05:50 +0800
X-Gm-Features: Aa3M54qeJ9oO9gUve3iQuv4wotcpT1dV554EcqaGge_ukWB8X2aM2MjYKiJ1nnY
Message-ID: <CADOC9A9W=xoWZUYAYLBYKa=ub3KjWPxTcZ-L68Doav2W51u+7w@mail.gmail.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH] package/fastfetch: new package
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWVnb3IsCgpZZWdvciBZZWZyZW1vdiA8eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+IOS6
jjIwMjblubQxMuaciDE15pel5ZGo5LqMIDIxOjIx5YaZ6YGT77yaCj4KPiBIaSBKdW4sCj4KPiBP
biBNb24sIERlYyAxNCwgMjAyNiBhdCAyOjM0IFBNIEp1biBZYW4gPGplcnJ5c3RldmUxMTAxQGdt
YWlsLmNvbT4gd3JvdGU6Cj4gPgo+ID4gRmFzdGZldGNoIGlzIGEgbmVvZmV0Y2gtbGlrZSB0b29s
IGZvciBkaXNwbGF5aW5nIHN5c3RlbSBpbmZvcm1hdGlvbiwKPiA+IHdyaXR0ZW4gaW4gQywgbWFr
aW5nIGl0IG11Y2ggZmFzdGVyIHRoYW4gbmVvZmV0Y2guCj4KPiBUaGFua3MgZm9yIGFkZHJlc3Np
bmcgdGhlIHYxIGNvbW1lbnRzLiBGb3IgdGhlIG5leHQgdmVyc2lvbiwgcGxlYXNlCj4gdXNlIC12
MyBpbiB0aGUgc3ViamVjdCBhbmQgYWRkIHRoZSBjaGFuZ2Vsb2cgYWZ0ZXIgdGhlICItLS0iLgo+
Cj4gSSByYW4gdXRpbHMvdGVzdC1wa2cgd2l0aCB0aGUgZGVmYXVsdCB0b29sY2hhaW5zOiBhcm12
NS11Y2xpYmMsCj4gYXJtdjctZ2xpYmMgYW5kIHg4Ni02NC1tdXNsIGJ1aWxkIGZpbmUgbm93ICh0
aGUgZmlyc3QgYW5kIGxhc3QgaGF2ZQo+IDUuMTAgaGVhZGVycywgc28gdGhlIG5vdXZlYXUgcGF0
Y2ggd29ya3MpLiBUaGUgYmFja3BvcnRlZCBwYXRjaAo+IG1hdGNoZXMgdXBzdHJlYW0gY29tbWl0
IDJmMTRkMzcxZDlhNiBhcGFydCBmcm9tIHRoZSBDSEFOR0VMT0cgaHVuay4KPgo+IEkgYWxzbyBi
dWlsdCBpdCBmb3IgeDg2XzY0IGdsaWJjIHdpdGggZGJ1cywgc3FsaXRlLCB6bGliLCBsaWJkcm0s
Cj4gZWxmdXRpbHMsIGx1YSwgbGliZ2xpYjIsIGZyZWV0eXBlLCB3YXlsYW5kLCBsaWJ4Y2IsIGxp
YlhyYW5kciBhbmQKPiBsaWJ2YSBlbmFibGVkLiBBbGwgb2YgdGhlbSBhcmUgZGV0ZWN0ZWQgKCJM
aWJyYXJ5OiBmb3VuZCAuLi4iKSwgc28gdGhlCj4gZXhwbGljaXQgZW5hYmxlL2Rpc2FibGUgYXBw
cm9hY2ggd29ya3MuIEEgZmV3IHJlbWFya3Mgb24gdGhlIGRldGFpbHM6Cj4KPiA+ICtpZmVxICgk
KEJSMl9QQUNLQUdFX0ZSRUVUWVBFKSx5KQo+ID4gK0ZBU1RGRVRDSF9ERVBFTkRFTkNJRVMgKz0g
ZnJlZXR5cGUKPiA+ICtGQVNURkVUQ0hfQ09ORl9PUFRTICs9IC1ERU5BQkxFX0ZSRUVUWVBFPU9O
Cj4KPiBFTkFCTEVfRlJFRVRZUEUgaXMgYSBjbWFrZV9kZXBlbmRlbnRfb3B0aW9uKCkgdGhhdCBp
cyBvbmx5IGF2YWlsYWJsZQo+IG9uIEFuZHJvaWQ6Cj4KPiBjbWFrZV9kZXBlbmRlbnRfb3B0aW9u
KEVOQUJMRV9GUkVFVFlQRSAiRW5hYmxlIGZyZWV0eXBlIiBPTiAiQU5EUk9JRCIgT0ZGKQo+Cj4g
c28gb24gTGludXggaXQgaXMgZm9yY2VkIHRvIE9GRiB3aGF0ZXZlciB3ZSBwYXNzLCBhbmQgZnJl
ZXR5cGUgd2FzIG5vdAo+IHVzZWQgaW4gbXkgYnVpbGQuIFBsZWFzZSBkcm9wIHRoaXMgYmxvY2sg
YW5kIGp1c3QgYWRkCj4gLURFTkFCTEVfRlJFRVRZUEU9T0ZGIHRvIHRoZSBsaXN0IGF0IHRoZSBl
bmQgKG9yIGxlYXZlIGl0IG91dCkuCj4KPiA+ICtpZmVxICgkKEJSMl9QQUNLQUdFX0xVQSkseSkK
PiA+ICtGQVNURkVUQ0hfREVQRU5ERU5DSUVTICs9IGx1YQo+ID4gK0ZBU1RGRVRDSF9DT05GX09Q
VFMgKz0gLURFTkFCTEVfTFVBPU9OCj4KPiBmYXN0ZmV0Y2ggb25seSBhY2NlcHRzIEx1YSA1LjMg
LSA1LjUuIFdpdGggQlIyX1BBQ0tBR0VfTFVBXzVfMT15LCBsdWEKPiBpcyBidWlsdCBmaXJzdCBi
dXQgdGhlbiByZWplY3RlZDoKPgo+IC0tIExpYnJhcnk6IEx1YSB2ZXJzaW9uIDUuMS41IGlzIG5v
dCBzdXBwb3J0ZWQsIHJlcXVpcmVzIDUuMy01LjUKPgo+IFNvIEknZCBtYWtlIHRoaXM6Cj4KPiBp
ZmVxICgkKEJSMl9QQUNLQUdFX0xVQV81XzQpJChCUjJfUEFDS0FHRV9MVUFfNV81KSx5KQo+Cj4g
PiAraWZlcSAoJChCUjJfUEFDS0FHRV9aRlMpLHkpCj4gPiArRkFTVEZFVENIX0RFUEVOREVOQ0lF
UyArPSB6ZnMKPiA+ICtGQVNURkVUQ0hfQ09ORl9PUFRTICs9IC1ERU5BQkxFX0xJQlpGUz1PTgo+
Cj4gRU5BQkxFX0xJQlpGUyBkb2Vzbid0IGxvb2sgZm9yIGFueXRoaW5nIGF0IGJ1aWxkIHRpbWUu
IE9uIExpbnV4LAo+IHpwb29sLmMgdXNlcyB0aGUgYnVuZGxlZCBsaWJ6ZnNfc2ltcGxpZmllZC5o
IGFuZCBkbG9wZW4oKXMgbGliemZzIGF0Cj4gcnVudGltZS4gU28gdGhlIHpmcyBidWlsZCBkZXBl
bmRlbmN5IGlzbid0IG5lZWRlZC4gWW91IGNhbiBkcm9wIHRoZQo+IGJsb2NrIGFuZCBrZWVwIHRo
ZSBkZWZhdWx0IChPTiksIG9yIHBhc3MgLURFTkFCTEVfTElCWkZTPU9GRgo+IHVuY29uZGl0aW9u
YWxseSBpZiB5b3UnZCByYXRoZXIgbm90IGhhdmUgaXQuCj4KClRoZXNlIGFsbCB3aWxsIGJlIGZp
eGVkIGluIHYzLgoKPiBSZWdhcmRzLAo+IFllZ29yCj4KPiAoUmV2aWV3IGRyYWZ0ZWQgd2l0aCBo
ZWxwIGZyb20gQ2xhdWRlLikKClJlZ2FyZHMsCkp1bgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBi
dWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2J1aWxkcm9vdAo=
