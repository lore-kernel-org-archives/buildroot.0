Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F049E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 08:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rfRlGgyG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=OlR6DJha
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEC3040A93;
	Fri, 25 Dec 2026 08:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HbxIgbNjkM8v; Fri, 25 Dec 2026 08:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CD10040AA8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798186663;
	b=HFcOOYSELRG9jNxYCOQIHhms8Txlh2nM0WSKzJpPX5/e0LzLOYYGFEuYsIxYbG4zNW3Y
	 8Gzh3aaYrDSj0+q0RO4Cw75RmIDzjkytwBb8fCRCo2WBiPgIOHi2zdsgOWeYudeLTb8Q3
	 2oqFfO3xyciZQ4GszPcK7S8xJFkTdxsV2XSuz7qKU2/iWfvhJWH77KE4jusjKtB+WWIrv
	 oJ4SBN3bjuvCtsl0j2gEtqFivlL5j3FkeYoha4dZ61rlFnqyGHJ3joWiOrsUVmDNHzDSs
	 oCgFe92opXvP9e0VVOAZodjovGj8WVuZ5CV5Hb75XvabfjCHfF/fRRgDHdOwtfI6KfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798186663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mNMX/1MGnjntqo8CZPKysFilMoy/sHu80h+397ggOCo=;
	b=XDHXIfWETjLkt6E10BsXSDSqWrFnBRXuFHMwMMPcVlfuhJJexnmzF4ehTGZ5i3N1xvVI
	 MgeaXAJwy90jm5cqEl8rHkWh3sVuehd9UENwwdvUIW9WD4o0uj+Vhs4uhskCI3/f+HikI
	 +k2x2E9E3jmY/OUJAGdyisYF4dH4HEn4a/9xZBjA4ZDiKIQG27hl7FgFDcu62aaudkG/3
	 NJmBqtSq8F5w8G1b5DKMV1ubaAxSc9m3wAJxV1mR0pEemNr4++rKwwSacp5hJaIcUZkh5
	 /u+s1rS4eUS+1IAhLPbIbp1l1P1eryq1lKD4pRQmxRK+i2hkXag70+pXS3Ph75VzvKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798186663;
	bh=mNMX/1MGnjntqo8CZPKysFilMoy/sHu80h+397ggOCo=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rfRlGgyGqB4Vj0HXaYL77CLjtjUrw0RDURjb5DpagJMHBWli5qr9IXj5O+FfMcV1X
	 U8hwdG1awf7o2J6WaE8DJyXwZWH9XPKiWmb0PBMWIiRMKVxL85YSAVyw/Wwl6HqJ96
	 OlwPHplWOqKtCHnYDmrYSz2g3eP85p3kbfWmEjsOgqXHEk2jQQ6wFaJlnYEoDnBkEo
	 5E/eSO92FiJNrmMscdcFh6mqzspZIyAZ68xF5fcuoAjcmosrHymvE3x1bgkPosNXkD
	 EFBmVR88a9OqsQYxU5ubiVf3WdHMktzA8l8AMSZsjSRc7g7LYakiGm40nG+iD1b5vr
	 wyL2dEuYzrxSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD10040AA8;
	Fri, 25 Dec 2026 08:17:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 294AE1A6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 08:17:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26D484005F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 08:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQDE1gnmZkIE for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 08:17:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D07D040070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OlR6DJha
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D07D040070
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 08:17:40 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so567890966b.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798186659; x=1798791459; darn=buildroot.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9h99xyzygfmO/UDsYTJglD7BBy0YzPGrUxNb+xTwh8w=;
 b=OlR6DJha7AL0/t81vFtwpbGjZiXeul7l+dN9x/uZCfqO/HJ+c+tbAhmwxKR+aekgMR
 DMJT/4pxiL7oMlzBG8ktY0e0tue3YF2tAaJHz9qmed9zdbrqA+kbJxhbPUoqG26XUDRy
 BS8BUDodK3u73xv6ZYlHoJlwuNa3hnugNyHbATDD5Dz9K/ot9tkZZwY7boXpZfafLugq
 6QZacVdNnGotfZtdh50gI4hjny+qFgtw3b1nfphY7e2FbOd64ViUNY0WExmqh8RiccwC
 QCy2O0F7/MA1A53Gr3xq4XIxh03Neo5+xhOMUy/MJc7fEZO6N0TJZYtZ7/jXXPlV20Hj
 je9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798186659; x=1798791459;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9h99xyzygfmO/UDsYTJglD7BBy0YzPGrUxNb+xTwh8w=;
 b=LRfWPqpN5jC8Gu5XIKIFT7YHKxyywg/3fg3rWAjO3Zv4smQHIVKHPjbQrU4rTLSyeJ
 sCIIHBxAef9xChAriv3fZ3Iah0padtjg4Os9bISl10l6a4nhlLgijU5KVWzDhe7WbOW7
 CbXQiMD+Ke6S7Yw0AKbdQnsdu7RnYHaKeHMkQEqdybruYq6LQU0ljXYba8RRj1e4LF62
 BxLnvrw2UI1nK2QxQI44HUVZwLXEo7i1okAXSrcwki2dBrF8n/WRPxZ/2HMhLAVexuRC
 vdh7ZAg1XwfmNKLPgpAQBYLJQz1CCm3xOFVzU5vq+09KZcAC+WdajuSrJ9NEZeplr4kV
 H8jQ==
X-Gm-Message-State: AB4q+uHyK6vjTeSfDbxD0AePG5Fh2GPAq10dlxBu8kCD0XMPzQfz6+9g
 gA9rv9Esk0X3QZLKN2zuK5R3hpBz9S6r2BQ2rWWbkNjaXeAQNhtHMNyxbNs0rbZadozb2gxvt1C
 fsrzYeyD7tn/gsTSjMvca2b+5rHifylk=
X-Gm-Gg: AZFdTZePr4QteJhWoPPr9jWmPxpctW9mf96OHXaK3rtWFhwBjQ+QJNsIt8sSElu0fYi
 XczDSGLZlcSfuW5UJZOaW8w6GDxGfQBVdlK4xhGYMXjJP+UML8S+GBjH0mU2IqKWDnkaYVngWfK
 6Ox3XTVsBEq4kyeSTdXNpMLJ5dCCyGdPZhoFrWCyU6Qo6xqZ0JbrTG3K+GdVpIzTKMjV3p5UXAX
 y3bnSPI/UTFGQEhJX8okM4FvCF4KIMKxznZQnGxnl+K8lI9mLsuJGp0lXkIOIrOBF9NT4CrhnT8
 gLshVWJ/dyCV3KygKMNfGiiO4WRiARGEUWenxerj3cOGFz9+UqUl7kpGzhKzdT7IqlnhqmKGDwQ
 03tLydkMDtmoxsQNuQ//J5FUpbUDf+2rhSQgjJEDrI6dgXueA/aokpuE9Whwn
X-Received: by 2002:a17:907:1ca7:b0:c55:9daa:8e5f with SMTP id
 a640c23a62f3a-c59ea92e37amr736863066b.49.1798186658678; Fri, 25 Dec 2026
 00:17:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225002730.34852-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225002730.34852-1-pepe.schlehofer@gmail.com>
From: Yegor Yefremov <yegorslists@googlemail.com>
Date: Fri, 25 Dec 2026 09:18:32 +0100
X-Gm-Features: Aa3M54qDXhOkkV2KB8msJKAKkxeFfjKBSrN2pMUXL9DWEWWdA2dlFKoldzpPFuM
Message-ID: <CAGm1_ksrk_Bvw0QKRQyhgpFZeQJhmpj95NXB_1tF7f6CvdxmRg@mail.gmail.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH] package/uhttpd: security bump version to
 git 93b05e0b65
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMjUsIDIwMjYgYXQgMToyN+KAr0FNIEpvc2VmIFNjaGxlaG9mZXIKPHBlcGUu
c2NobGVob2ZlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gRml4ZXMgdGhlIGZvbGxvd2luZyBzZWN1
cml0eSBpc3N1ZXM6Cj4KPiAtIENWRS0yMDI2LTU1NjEyLCBDVkUtMjAyNi01NTYxMywgQ1ZFLTIw
MjYtNTU2MTQsIENWRS0yMDI2LTE1ODMyNToKPiAgIEhUVFAgcmVxdWVzdCBzbXVnZ2xpbmcKPiAt
IENWRS0yMDI2LTEwMjMzOCwgQ1ZFLTIwMjYtMTU4MzA5OiBtZW1vcnkgZXhoYXVzdGlvbgo+IC0g
Q1ZFLTIwMjYtMTU4MzA4OiBvdXQtb2YtYm91bmRzIHdyaXRlIGluIFBPU1QgL3VidXMvY2FsbAo+
IC0gQ1ZFLTIwMjYtMTU4OTI1OiBjb25uZWN0aW9ucyBhcmUgbmV2ZXIgZnJlZWQgYWZ0ZXIgL3Vi
dXMvc3Vic2NyaWJlCj4gLSBHSFNBLTc4OGgtdzVtNC1qNXh2OiBoZWFwIGNvcnJ1cHRpb24gaW4g
dGhlIHVidXMgbGlzdCBtZXRob2QsIHdoaWNoCj4gICBhbGxvd3MgcmVtb3RlIGNvZGUgZXhlY3V0
aW9uCj4gLSBHSFNBLTN4bTQtbXBxdi1xM3dyOiBjcmFzaCBpbiB0aGUgcGFyc2VyIG9mIGNodW5r
ZWQgcmVxdWVzdHMKPiAtIEdIU0EtcDJoZi0zaHBqLWhmcGM6IHVuZmluaXNoZWQgcmVxdWVzdHMg
YmxvY2sgYWxsIHNjcmlwdHMKPiAtIEdIU0EtOG0yMi1mNGhwLWhwcDQ6IG91dC1vZi1ib3VuZHMg
cmVhZCBpbiB0aGUgdWJ1cyBsaXN0IG1ldGhvZAo+Cj4gSXQgYWxzbyBmaXhlcyBhIGNyYXNoIG9u
IGFhcmNoNjQgdGhhdCBjYW1lIHdpdGggdGhlIGxpYnVib3ggYnVtcCBpbgo+IGNvbW1pdCA4MTVi
ZjA4MmYwLiB1aHR0cGQgZGllZCBhcyBzb29uIGFzIG1vcmUgc2NyaXB0IHJlcXVlc3RzIGNhbWUg
YXQKPiBvbmNlIHRoYW4gaXQgcnVucyBpbiBwYXJhbGxlbCwgd2hpY2ggaXMgdGhyZWUgYnkgZGVm
YXVsdC4KPgo+IEhUVFAgQmFzaWMgQXV0aCBub3cgYWxzbyBjb3ZlcnMgdGhlIEx1YSBhbmQgdWJ1
cyBVUkwgcHJlZml4ZXMuCj4KPiBUaGUgaGFzaCBvZiB1aHR0cGQuaCBjaGFuZ2VkIGJlY2F1c2Ug
b2YgdGhlIGNvZGUgaW4gaXQsIHRoZSBsaWNlbnNlCj4gdGV4dCBpcyB0aGUgc2FtZS4KPgo+IFNp
Z25lZC1vZmYtYnk6IEpvc2VmIFNjaGxlaG9mZXIgPHBlcGUuc2NobGVob2ZlckBnbWFpbC5jb20+
CgpSZXZpZXdlZC1ieTogWWVnb3IgWWVmcmVtb3YgPHllZ29yc2xpc3RzQGdvb2dsZW1haWwuY29t
PgoKPiAtLS0KPiBUZXN0ZWQgd2l0aCB1dGlscy90ZXN0LXBrZyBvbiBmb3VyIHRvb2xjaGFpbnMg
YW5kIGJ5IGhhbmQgb24geDg2LTY0IGFuZAo+IGFhcmNoNjQ6IHN0YXRpYyBmaWxlcywgQ0dJLCBM
dWEsIHVidXMsIEJhc2ljIEF1dGggYW5kIEhUVFBTLgo+Cj4gVGhlIHBhdGNoIGFwcGxpZXMgdG8g
MjAyNi4xMS54IGFzIHdlbGwuIEl0IGJ1aWxkcyB0aGVyZSBhbmQgd29ya3Mgd2l0aAo+IHRoZSBv
bGRlciBsaWJ1Ym94Lgo+Cj4gIHBhY2thZ2UvdWh0dHBkL3VodHRwZC5oYXNoIHwgNCArKy0tCj4g
IHBhY2thZ2UvdWh0dHBkL3VodHRwZC5tayAgIHwgMiArLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9wYWNrYWdlL3Vo
dHRwZC91aHR0cGQuaGFzaCBiL3BhY2thZ2UvdWh0dHBkL3VodHRwZC5oYXNoCj4gaW5kZXggMDE1
YTA0YWY1YS4uNjM5NzA0MmE2MiAxMDA2NDQKPiAtLS0gYS9wYWNrYWdlL3VodHRwZC91aHR0cGQu
aGFzaAo+ICsrKyBiL3BhY2thZ2UvdWh0dHBkL3VodHRwZC5oYXNoCj4gQEAgLTEsMyArMSwzIEBA
Cj4gICMgTG9jYWxseSBjYWxjdWxhdGVkCj4gLXNoYTI1NiAgNTgzNWNlZDVmZDY3MzU4Yjk1YzA3
ZDQxYTNlMmE1OTkxNzE5MDQ4Zjk5YjVkNDNiZjE5MTI4NzUyNGQ4ZmFiZSAgdWh0dHBkLTUwNmUy
NDk4N2I5N2ZiYzg2NjAwNWJmYjcxMzE2YmQ2MzYwMWExZWYtZ2l0NC50YXIuZ3oKPiAtc2hhMjU2
ICBiOThkZTEyMGJjZTU1NGRlN2QyMDVmYmM1NzM0YzJiNzI5NzNlNTVjZTM2ZWY2NDAzNTEwYzQ1
ODNjYmUyZTE0ICB1aHR0cGQuaAo+ICtzaGEyNTYgIDdjNDA3M2E0MWUzZWJiMDQ3NDcxOWZjYmU3
N2JjNjIyZWI3YWQyMmVhNTY0NmYyYTk2YTFkMGY5ZTM4NTQzYmYgIHVodHRwZC05M2IwNWUwYjY1
ZDkxYzIzYzVhYThmZGRlMzc4ZGYxZjE3NGVjNzFkLWdpdDQudGFyLmd6Cj4gK3NoYTI1NiAgY2Jk
MDQ2YjRiZDQ2MDdkYzI4MzQ0NDU1NmNmZDQ0MDlmZjg4NWMxZTViNzZhMmI3ZjVkODIxMmJlOTdl
MTFlZCAgdWh0dHBkLmgKPiBkaWZmIC0tZ2l0IGEvcGFja2FnZS91aHR0cGQvdWh0dHBkLm1rIGIv
cGFja2FnZS91aHR0cGQvdWh0dHBkLm1rCj4gaW5kZXggMmFkZjQwOTQ4Ny4uMDJmNTAxNWM4MSAx
MDA2NDQKPiAtLS0gYS9wYWNrYWdlL3VodHRwZC91aHR0cGQubWsKPiArKysgYi9wYWNrYWdlL3Vo
dHRwZC91aHR0cGQubWsKPiBAQCAtNCw3ICs0LDcgQEAKPiAgIwo+ICAjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIwo+Cj4gLVVIVFRQRF9WRVJTSU9OID0gNTA2ZTI0OTg3Yjk3ZmJjODY2MDA1YmZiNzEz
MTZiZDYzNjAxYTFlZgo+ICtVSFRUUERfVkVSU0lPTiA9IDkzYjA1ZTBiNjVkOTFjMjNjNWFhOGZk
ZGUzNzhkZjFmMTc0ZWM3MWQKPiAgVUhUVFBEX1NJVEUgPSBodHRwczovL2dpdC5vcGVud3J0Lm9y
Zy9wcm9qZWN0L3VodHRwZC5naXQKPiAgVUhUVFBEX1NJVEVfTUVUSE9EID0gZ2l0Cj4gIFVIVFRQ
RF9MSUNFTlNFID0gSVNDCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKaHR0
cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
