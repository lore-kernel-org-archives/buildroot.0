Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178D6606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 20:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zzwu1Jtn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH8NcUB0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D499C8111D;
	Tue,  1 Dec 2026 20:02:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-TKJbIz8MZT; Tue,  1 Dec 2026 20:02:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C69B381121
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796155352;
	b=tT++8CR/YlpclBbKpfP/QjCmxyBMwX3Vv2FxIAIrMoTjY576Fqv63FL/9TOU54cB/qJ6
	 Jy6tYvTTbPtJUSsAZh6pAiIBXH+12Pfx5oeT+akCBdS39qhN+zZdSnFk5FBqnc8OY80Ou
	 ymZQ6KR/aooRDEWjQQ6Mt34eSYxSKNqDEFezprYujW8ykxFFbSfTqHmUr0i7So9rTEzEi
	 gqPNcA3hE5RrypmWn2oBQBmiDuA+rIT7aZjBt8h2lZgJzrFvsata+et9mAUZsb+n9Q6q3
	 59xPxDfi7tAc1v+6JGfsnjaV5wBvvID4Zig3XpEuoyxSMhxApC10+lb+xPraERcywkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796155352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3shzIlHIbS938VBJQ2apBWjxlKEDZ+Y3r/GiiApNm2I=;
	b=efOD5luq3XlPTAvupCYoFuRZMJwLH3DmW7kl3eqS8gK/Gn3Lijzz+qxhhCHiNgTbL1+S
	 PtrzeC0LV5mufTAWIpB0YtwmSoGCh/ZMCwm3M3OkfOpJHpHxRofWtXpIQuj1e1YtTOUGJ
	 T7g/thrXcj4cW4jpWLogUCEniNpnckZ0/+EvoqbnKlcObveeG94AAK+++NRWfOp274vFY
	 fJz72q9GDAFbUuTu+7hiuTJKkH4TFStPqoVO4FO0nnOHIEltPHj1xuHhUwLYLz4KsQm8J
	 oGZQP2EHu2aNOfMincJyXIkyFe0TiUeAOAlpZfItneuC//kC/wK45uT4vgQGVYef9cQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=fail header.from=leroys.fr;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hH8NcUB0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796155352;
	bh=3shzIlHIbS938VBJQ2apBWjxlKEDZ+Y3r/GiiApNm2I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zzwu1Jtnd835gG+SP/Qj7kjeCzOuHCgo4wrsSwajax565nIYHDulkI4D5btE8hRKP
	 qqtuT4tBHzAx5kYM0UTV579vQoKQIBdQGw08hscM+0J9JbkwfwPn55zweIXGcCPZ5j
	 d6JFuRqpPpbIT4bR+ZnY3ZeEfFA49J/Pz/OLOxWkfEvpxFqcgAKqAftraEJr15Jwr5
	 8vXABKSWF+BS4y+B6naVaGfybTim7VcX3qiDdPhURydUEPiVbz6Qc1PJVxRB4MlqSF
	 UZ6tTQtTr8oba8688evWSFFyEf5Z0H2cuqHK3BsS2QoAe9ZSGa9j8AeG1yFU+GKlld
	 20lFxRF7NQO0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C69B381121;
	Tue,  1 Dec 2026 20:02:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DE57472
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:02:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 044D0811D0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H1AxPYtLcZX5 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 20:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8D1128111D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=maxime.leroys@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=leroys.fr
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=hH8NcUB0
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8D1128111D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 20:02:27 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so84171905e9.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 12:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796155345; x=1796760145; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sTeTis6qdVZuvfP83xpLYd9ZKCGENm7I5E//vf5hv4o=;
 b=hH8NcUB094ZdvNV3sqN5dH9LDv/vze2rzIivBWOe9Si8XfxMdVFw2HPxizmpFhUaPG
 /w3SXIrop76KZMcvl+THkM8en/EU6hLHpYfumbOnM49typGdSTD5FpogyRRGUHbNMaN3
 Xs61vc2BAxMW8bVlQtgtXtSxJu1vktfKeRG/cy88egZaGfuT8HHiCAwcqOVWsPRQYjkV
 ZpMxPz1OedETSxKgvF5XF5KBtu35jh85q3spNSxH6aVPs83VdMc277i23JsF6AMUH601
 hCeEwFu9kbDLqAxE/OsUnJd7xgpqJs38vnsQGWrt2ghD1L96CzeJWRIpW3ayMN4/t7M0
 VkMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796155345; x=1796760145;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sTeTis6qdVZuvfP83xpLYd9ZKCGENm7I5E//vf5hv4o=;
 b=UYUZcsV12Jaqk94bxy0RyEDP179ocW8gfPN7dRUJUJ96isDX26vHKPlxiusZCtOjVp
 Q8qkqlJdTHYy9qs8UlbAGpqIBCILaiaX8MlCm1T4FvVM2rVieCRRDSQa5aaHhfgdtJ1E
 mknFkX/uT4x6yQSIGSmsRBUDZdMAij6EK4HlA+eR7NnMpgaux9wxXXDqkE7nF/KJc2/I
 Dvxkb6mfR3xd+p1AFaS4Du+JtobeOXJCrnXra+wzwRnm6sl28zIjpCYHWzw5WvR6jcsG
 /UoTWKAITA8O4CjDiZHMu3Jc1X8aHIFX+/4d65+u5j9ZObfRSSVqMFPvT/avigbZRa9C
 r8IA==
X-Gm-Message-State: APuU4Z/aea8bj1O/2+6S/65H2GAN5k4JdqmanikbsL9/nY2qoUNoOVC5
 tWbyH4Ro7jRMvOX6jef7Rddpo8iR7Uc2DZR7X8N6/jP0RMzngI0YnbxLKSkOrA==
X-Gm-Gg: AZFdTZf2hJGusmyk6ss6ly6vdwdMReoAHXxtwRX2NXg7nF69YVyfJznkCnptgzEN7zk
 EOKUWE141ihUY6w0+fJxrACiFOLzHWb+NHpqOau+X1p9xpf0BgB543bNHw/3ZIKCXtP5S3xcC9x
 3+cvG4i3/vyOSGDBrMx6kaNzORCzhtj29FvJYYFSmow8Xc+SxDvyjyobXHKGhpB60Arz53PTyC3
 QYIx3vC7CoAN2BjaWfE3hDXw4qSMpijmulvaDM9wrw5TVOxwYTVMubT+sGhAJ+tV0+yJPX4yg5t
 fmKraBPoeKOGV1S3aBKo8hxmiKFQfGiVCRrFczM7lk5HAcjFXZQpEeoI74el/SeDS/CLPAM1/1c
 NW5XnPBAyu5PXon0LMSgTEdM0il9YvLqtphfwP9Vi+Ru7uwbgU26i8jKk1NhMuNmnA9E1oMjisI
 fcjg3lewKEWHEqeYR0G8iK1lWLGJ6lEt87MTph4Z5h/AD9TQoUQRvmm2j1Pudt2xDUfTHP0OMek
 cQyyTqJteZAoQx4x5rgyVfDYv2SVjPzciegMyrQYMMb5uaLNQzer7z3zaoRKq8zRNOQ4frwJ7Ga
 +gnk3v1rRIP4zNGpw6TRhA/Se4vIy+MTlXzKSACYq70qINUfILgx7jFk/OY=
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id
 5b1f17b1804b1-4bb888169d0mr827277955e9.20.1796155345018; 
 Tue, 01 Dec 2026 12:02:25 -0800 (PST)
Received: from freepad.home ([2a01:e0a:1248:bd70:6308:e87:62c1:3a86])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9065744esm600063495e9.1.2026.12.01.12.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:02:24 -0800 (PST)
From: Maxime Leroy <maxime@leroys.fr>
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>, Vincent Jardin <vjardin@free.fr>,
 Maxime Leroy <maxime@leroys.fr>
Date: Tue,  1 Dec 2026 21:01:33 +0100
Message-ID: <20261201200218.3300504-2-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201200218.3300504-1-maxime@leroys.fr>
References: <20261201200218.3300504-1-maxime@leroys.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/dpdk: bump version to 26.11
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RHJvcCBwYXRjaCAwMDAyLCBtZXJnZWQgdXBzdHJlYW0gd2l0aCBjb21taXQgYWY0Nzg0ZTkzY2M1
CigiZXhhbXBsZXMvdm1fcG93ZXJfbWFuYWdlcjogZml4IGluY2x1ZGVzIikuCgpSZWZyZXNoIHBh
dGNoIDAwMTAgYW5kIHJlbmFtZSBpdCB0byAwMDAyLiBJdCBubyBsb25nZXIgYXBwbGllcyBzaW5j
ZQp1cHN0cmVhbSBjb21taXQgNGEzZmQ1N2I5NmUxICgiYnVpbGQ6IGZpeCBjcm9zcy1jb21waWxh
dGlvbiB0bwp4ODYtNjQiKSBhZGRlZCBsaW5lcyBpbiBpdHMgY29udGV4dC4KClRoZSB0ZXN0cyBt
ZXNvbiBvcHRpb24gaXMgZGVwcmVjYXRlZCBhbmQgaXRzIHZhbHVlIGlzIGlnbm9yZWQgc2luY2UK
dXBzdHJlYW0gY29tbWl0IDFlNGYzY2MzMWQzZiAoImJ1aWxkOiBkZXByZWNhdGUgc3RhbmRhbG9u
ZSB0ZXN0cwpvcHRpb24iKS4gVGhlIHVuaXQgdGVzdHMgYXJlIG5vdyB0aGUgInRlc3QiIGFwcGxp
Y2F0aW9uLCB3aGljaCBpcwpidWlsdCBieSBkZWZhdWx0LCBzbyB1c2UgZGlzYWJsZV9hcHBzIHRv
IG5vdCBidWlsZCBpdCB3aGVuCkJSMl9QQUNLQUdFX0RQREtfVEVTVFMgaXMgbm90IHNldC4KClJl
bW92ZSB0aGUgb3B0aW9uYWwgbGliYnNkIGRlcGVuZGVuY3ksIHVudXNlZCBzaW5jZSB1cHN0cmVh
bSBjb21taXQKZjkwNWVkODAzZjZhICgiYnVpbGQ6IGRyb3AgZGVwZW5kZW5jeSBvbiBsaWJic2Qi
KS4KClNlZSB0aGUgcmVsZWFzZSBub3RlIG9mIHRoZSBuZXcgdmVyc2lvbjoKaHR0cHM6Ly9kb2Mu
ZHBkay5vcmcvZ3VpZGVzLTI2LjExL3JlbF9ub3Rlcy9yZWxlYXNlXzI2XzExLmh0bWwKClNpZ25l
ZC1vZmYtYnk6IE1heGltZSBMZXJveSA8bWF4aW1lQGxlcm95cy5mcj4KLS0tClRlc3RlZCB3aXRo
IHRlc3QtcGtnOgogIEJSMl9QQUNLQUdFX0RQREs9eQogIEJSMl9QQUNLQUdFX0RQREtfRVhBTVBM
RVM9eQogIEJSMl9QQUNLQUdFX0RQREtfVEVTVFM9eQpodHRwczovL2dpdGxhYi5jb20vbWF4aW1l
LWxlcm95L2J1aWxkcm9vdC8tL3BpcGVsaW5lcy8zMTM5MTM4NjI2CgogIEJSMl9QQUNLQUdFX0RQ
REs9eQogIEJSMl9QQUNLQUdFX0dST1VUPXkKaHR0cHM6Ly9naXRsYWIuY29tL21heGltZS1sZXJv
eS9idWlsZHJvb3QvLS9waXBlbGluZXMvMzEzOTEzODY1NgoKICBCUjJfUEFDS0FHRV9EUERLPXkK
ICBCUjJfUEFDS0FHRV9EUERLX0FQUFNfTElTVD0idGVzdC1wbWQiCiAgQlIyX1BBQ0tBR0VfRFBE
S19URVNUUz15Cmh0dHBzOi8vZ2l0bGFiLmNvbS9tYXhpbWUtbGVyb3kvYnVpbGRyb290Ly0vcGlw
ZWxpbmVzLzMxMzkxMzg0MjIKKC91c3IvYmluL2RwZGstdGVzdCBpcyBpbnN0YWxsZWQgb24gYm9v
dGxpbi14ODYtNjQtZ2xpYmMsCmJvb3RsaW4tYWFyY2g2NC1nbGliYyBhbmQgYXJtLWFhcmNoNjQp
CgpUZXN0ZWQgd2l0aCB0aGUgdGVzdHMucGFja2FnZS50ZXN0X2RwZGsgcnVudGltZSB0ZXN0Ogpo
dHRwczovL2dpdGxhYi5jb20vbWF4aW1lLWxlcm95L2J1aWxkcm9vdC8tL3BpcGVsaW5lcy8zMTM5
MTM4Nzc3CgogLi4uaWxkLnBhdGNoID0+IDAwMDItRml4LWFhcmNoNjQtYnVpbGQucGF0Y2h9IHwg
IDYgKy0tCiAuLi5yX21hbmFnZXItYWRkLW1pc3Npbmctc3RkbGliLmgtaGVhZGUucGF0Y2ggfCA0
NiAtLS0tLS0tLS0tLS0tLS0tLS0tCiBwYWNrYWdlL2RwZGsvZHBkay5oYXNoICAgICAgICAgICAg
ICAgICAgICAgICAgfCAgNCArLQogcGFja2FnZS9kcGRrL2RwZGsubWsgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgMTUgKysrLS0tCiA0IGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyks
IDYwIGRlbGV0aW9ucygtKQogcmVuYW1lIHBhY2thZ2UvZHBkay97MDAxMC1GaXgtYWFyY2g2NC1i
dWlsZC5wYXRjaCA9PiAwMDAyLUZpeC1hYXJjaDY0LWJ1aWxkLnBhdGNofSAoOTQlKQogZGVsZXRl
IG1vZGUgMTAwNjQ0IHBhY2thZ2UvZHBkay8wMDAyLWV4YW1wbGVzLXZtX3Bvd2VyX21hbmFnZXIt
YWRkLW1pc3Npbmctc3RkbGliLmgtaGVhZGUucGF0Y2gKCmRpZmYgLS1naXQgYS9wYWNrYWdlL2Rw
ZGsvMDAxMC1GaXgtYWFyY2g2NC1idWlsZC5wYXRjaCBiL3BhY2thZ2UvZHBkay8wMDAyLUZpeC1h
YXJjaDY0LWJ1aWxkLnBhdGNoCnNpbWlsYXJpdHkgaW5kZXggOTQlCnJlbmFtZSBmcm9tIHBhY2th
Z2UvZHBkay8wMDEwLUZpeC1hYXJjaDY0LWJ1aWxkLnBhdGNoCnJlbmFtZSB0byBwYWNrYWdlL2Rw
ZGsvMDAwMi1GaXgtYWFyY2g2NC1idWlsZC5wYXRjaAppbmRleCA1NWMzMWMzNjQ3Li45NmE5YWVh
M2NmIDEwMDY0NAotLS0gYS9wYWNrYWdlL2RwZGsvMDAxMC1GaXgtYWFyY2g2NC1idWlsZC5wYXRj
aAorKysgYi9wYWNrYWdlL2RwZGsvMDAwMi1GaXgtYWFyY2g2NC1idWlsZC5wYXRjaApAQCAtMjEs
MTEgKzIxLDExIEBAIExpbmtzOiBjaGVycnktcGlja2VkIGZyb20gaHR0cHM6Ly9naXRodWIuY29t
L2pvbGl2YWluL2RwZGsvY29tbWl0L2M1ZWEwOTFhNzRiYmZhCiAgMSBmaWxlIGNoYW5nZWQsIDMg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL2NvbmZpZy9tZXNv
bi5idWlsZCBiL2NvbmZpZy9tZXNvbi5idWlsZAotaW5kZXggOGM4YjAxOWMyNS4uZWE0OGU1NWNl
MyAxMDA2NDQKK2luZGV4IGE1N2NlODguLjRjZjYxNzkgMTAwNjQ0CiAtLS0gYS9jb25maWcvbWVz
b24uYnVpbGQKICsrKyBiL2NvbmZpZy9tZXNvbi5idWlsZAotQEAgLTE3NiwxMCArMTc2LDEwIEBA
IGlmIG5vdCBpc19tc19jb21waWxlcgotICAgICBlbHNlCitAQCAtMTg1LDEwICsxODUsMTAgQEAg
aWYgbm90IGlzX21zX2NvbXBpbGVyCisgICAgICAgICBlbmRpZgogICAgICAgICAgbWFjaGluZV9h
cmdzICs9ICctbWFyY2g9JyArIGNwdV9pbnN0cnVjdGlvbl9zZXQKICAgICAgICAgICMgYXJtIG1h
bmFnZXMgZ2VuZXJpYy9hdXRvIGNvbmZpZyBpbiBjb25maWcvYXJtL21lc29uLmJ1aWxkCiAtICAg
ICAgICBpZiBjcHVfaW5zdHJ1Y3Rpb25fc2V0ICE9ICdnZW5lcmljJyBhbmQgY3B1X2luc3RydWN0
aW9uX3NldCAhPSAnYXV0bycKZGlmZiAtLWdpdCBhL3BhY2thZ2UvZHBkay8wMDAyLWV4YW1wbGVz
LXZtX3Bvd2VyX21hbmFnZXItYWRkLW1pc3Npbmctc3RkbGliLmgtaGVhZGUucGF0Y2ggYi9wYWNr
YWdlL2RwZGsvMDAwMi1leGFtcGxlcy12bV9wb3dlcl9tYW5hZ2VyLWFkZC1taXNzaW5nLXN0ZGxp
Yi5oLWhlYWRlLnBhdGNoCmRlbGV0ZWQgZmlsZSBtb2RlIDEwMDY0NAppbmRleCA4OTk4NDJjMmIy
Li4wMDAwMDAwMDAwCi0tLSBhL3BhY2thZ2UvZHBkay8wMDAyLWV4YW1wbGVzLXZtX3Bvd2VyX21h
bmFnZXItYWRkLW1pc3Npbmctc3RkbGliLmgtaGVhZGUucGF0Y2gKKysrIC9kZXYvbnVsbApAQCAt
MSw0NiArMCwwIEBACi1Gcm9tIDlmNmMzMTkxYjMxNzgyOTRkNjk4Y2RjYTg1OWNlOWRhYzc4NTE3
ZmYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCi1Gcm9tOiBHdWlsbGF1bWUgR2FyZGV0IDxHdWls
bGF1bWUuR2FyZGV0QGFybS5jb20+Ci1EYXRlOiBUaHUsIDI5IEF1ZyAyMDI0IDE2OjMzOjE5ICsw
MjAwCi1TdWJqZWN0OiBbUEFUQ0hdIGV4YW1wbGVzL3ZtX3Bvd2VyX21hbmFnZXI6IGFkZCBtaXNz
aW5nIDxzdGRsaWIuaD4gaGVhZGVyCi0gaW5jbHVkZSBmb3Igc3RydG9sCi1NSU1FLVZlcnNpb246
IDEuMAotQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04Ci1Db250ZW50LVRy
YW5zZmVyLUVuY29kaW5nOiA4Yml0Ci0KLXN0cnRvbCBpcyBkZWZpbmVkIGluIHN0ZGxpYi5oCi0K
LUZpeGVzIHRoZSBmb2xsb3dpbmcgYnVpbGQgZmFpbHVyZToKLQotLi4vZXhhbXBsZXMvdm1fcG93
ZXJfbWFuYWdlci9ndWVzdF9jbGkvdm1fcG93ZXJfY2xpX2d1ZXN0LmM6IEluIGZ1bmN0aW9uIOKA
mGNtZF9xdWVyeV9mcmVxX2xpc3RfcGFyc2Vk4oCZOgotLi4vZXhhbXBsZXMvdm1fcG93ZXJfbWFu
YWdlci9ndWVzdF9jbGkvdm1fcG93ZXJfY2xpX2d1ZXN0LmM6MjA4OjQyOiBlcnJvcjogaW1wbGlj
aXQgZGVjbGFyYXRpb24gb2YgZnVuY3Rpb24g4oCYc3RydG9s4oCZOyBkaWQgeW91IG1lYW4g4oCY
c3RydG9r4oCZPyBbLVdpbXBsaWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbl0KLSAgMjA4IHwgICAg
ICAgICAgICAgICAgIGxjb3JlX2lkID0gKHVuc2lnbmVkIGludClzdHJ0b2wocmVzLT5jcHVfbnVt
LCAmZXAsIDEwKTsKLSAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBefn5+fn4KLSAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBzdHJ0b2sKLQotRml4ZXM6IDBlOGY0NzQ5MWYwOTBmNDRhNDk1NjQyOWNiMjdmNjk0MmI2
NjE4YjAgKCJleGFtcGxlcy92bV9wb3dlcjogYWRkIGNvbW1hbmQgdG8gcXVlcnkgQ1BVIGZyZXF1
ZW5jeSIpCi1TaWduZWQtb2ZmLWJ5OiBHdWlsbGF1bWUgR2FyZGV0IDxndWlsbGF1bWUuZ2FyZGV0
QGFybS5jb20+Ci1bVGhvbWFzOgotLSByZXRyaWV2ZSBwYXRjaCBmcm9tCi1odHRwczovL2J1aWxk
Lm9wZW5zdXNlLm9yZy9wcm9qZWN0cy9vcGVuU1VTRTo0MjpGYWN0b3J5LUNhbmRpZGF0ZXMtQ2hl
Y2svcGFja2FnZXMvZHBkay9maWxlcy8wMDAxLWV4YW1wbGVzLXZtX3Bvd2VyX21hbmFnZXItYWRk
LW1pc3NpbmctaGVhZGVyLnBhdGNoP2V4cGFuZD0xCi0tIGltcHJvdmUgY29tbWl0IG1lc3NhZ2Vd
Ci1TaWduZWQtb2ZmLWJ5OiBUaG9tYXMgUGV0YXp6b25pIDx0aG9tYXMucGV0YXp6b25pQGJvb3Rs
aW4uY29tPgotVXBzdHJlYW06IGh0dHBzOi8vbWFpbHMuZHBkay5vcmcvYXJjaGl2ZXMvZGV2LzIw
MjYtQXVndXN0LzM0NDU1Mi5odG1sCi0tLS0KLSBleGFtcGxlcy92bV9wb3dlcl9tYW5hZ2VyL2d1
ZXN0X2NsaS92bV9wb3dlcl9jbGlfZ3Vlc3QuYyB8IDEgKwotIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKQotCi1kaWZmIC0tZ2l0IGEvZXhhbXBsZXMvdm1fcG93ZXJfbWFuYWdlci9ndWVz
dF9jbGkvdm1fcG93ZXJfY2xpX2d1ZXN0LmMgYi9leGFtcGxlcy92bV9wb3dlcl9tYW5hZ2VyL2d1
ZXN0X2NsaS92bV9wb3dlcl9jbGlfZ3Vlc3QuYwotaW5kZXggNDExNDU5M2NlZS4uNjNhNTljOGIx
MCAxMDA2NDQKLS0tLSBhL2V4YW1wbGVzL3ZtX3Bvd2VyX21hbmFnZXIvZ3Vlc3RfY2xpL3ZtX3Bv
d2VyX2NsaV9ndWVzdC5jCi0rKysgYi9leGFtcGxlcy92bV9wb3dlcl9tYW5hZ2VyL2d1ZXN0X2Ns
aS92bV9wb3dlcl9jbGlfZ3Vlc3QuYwotQEAgLTYsNiArNiw3IEBACi0gI2luY2x1ZGUgPHN0ZGlu
dC5oPgotICNpbmNsdWRlIDxzdHJpbmcuaD4KLSAjaW5jbHVkZSA8c3RkaW8uaD4KLSsjaW5jbHVk
ZSA8c3RkbGliLmg+Ci0gI2luY2x1ZGUgPHRlcm1pb3MuaD4KLSAKLSAjaW5jbHVkZSA8Y21kbGlu
ZV9yZGxpbmUuaD4KLS0tIAotMi41NS4wCi0KZGlmZiAtLWdpdCBhL3BhY2thZ2UvZHBkay9kcGRr
Lmhhc2ggYi9wYWNrYWdlL2RwZGsvZHBkay5oYXNoCmluZGV4IGY1MTk3YTdjNTEuLmFjZmYwYjhj
OTMgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvZHBkay9kcGRrLmhhc2gKKysrIGIvcGFja2FnZS9kcGRr
L2RwZGsuaGFzaApAQCAtMSw2ICsxLDYgQEAKICMgTG9jYWxseSBjb21wdXRlZAotc2hhMjU2ICA1
MDI3MmYyMTRiMmU3ZmQyM2RjOWI2YjRkNTQwOGI1NDc5ODAyMWIxOTYxMTMzOTI5ODc4NGZhYTVh
MTg5YjQzICBkcGRrLTI1LjExLjQudGFyLnh6CitzaGEyNTYgIDM5MmI3YmU1ZDgzMGVjZDY4NDJj
ZTEyZjVkYmQ1MzBmODIxMWMyMGVmZWJjNjVlNzk5MmRmZTE1ZWUzMmVkMzMgIGRwZGstMjYuMTEu
dGFyLnh6CiBzaGEyNTYgIDlhY2M0YmM4NzFhNDc0MjU1MDE1OGUzNjk2ZGNiMzgxOTUzMTcyZWY4
MDhkMDRjYTI0ODE4NGY5ZjYzMjI3MTIgIGxpY2Vuc2UvYnNkLTMtY2xhdXNlLnR4dAogc2hhMjU2
ICBlYzUxNDU1NGYxYjllOTBjNGY1NTE2NzI2N2MyMmRhOWQ1MTFmODg0ODc3YzMyYTViMThiZWU2
YjdjOGIxOGNkICBsaWNlbnNlL2V4Y2VwdGlvbnMudHh0CiBzaGEyNTYgIDZjNTRjNGQ0NGZhZjNj
YmE4MjliM2QwYzIxYzY5NTU5NTNlNzU4NzY3MDE4ZmQ3MjQ0ZjgwOWIwMWQ0ZjQ4NDUgIGxpY2Vu
c2UvbWl0LnR4dAotc2hhMjU2ICBjYWUxNzgwNTJjOTY5NTk3NDFhY2I3ZjAwNjM0YTA5YTgyOTRl
NmNhZmI1YWQ1M2UxNThkNjNlMzUxMDg3NWFiICBsaWNlbnNlL1JFQURNRQorc2hhMjU2ICBkZDE2
ODQyY2RhYjE5MmRiMjQwMDQwMjY1NzQ5MTBiMTYzZTAzMTVjYmMwYWFiYzU4NTMwODA4NjcxNDJl
OTEyICBsaWNlbnNlL1JFQURNRQpkaWZmIC0tZ2l0IGEvcGFja2FnZS9kcGRrL2RwZGsubWsgYi9w
YWNrYWdlL2RwZGsvZHBkay5tawppbmRleCA1MzQxMDlmNGU5Li41NWE4Njg2ODg1IDEwMDY0NAot
LS0gYS9wYWNrYWdlL2RwZGsvZHBkay5taworKysgYi9wYWNrYWdlL2RwZGsvZHBkay5tawpAQCAt
NCw3ICs0LDcgQEAKICMKICMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjCiAKLURQREtfVkVSU0lPTiA9
IDI1LjExLjQKK0RQREtfVkVSU0lPTiA9IDI2LjExCiBEUERLX1NPVVJDRSA9IGRwZGstJChEUERL
X1ZFUlNJT04pLnRhci54egogRFBES19TSVRFID0gaHR0cHM6Ly9mYXN0LmRwZGsub3JnL3JlbAog
RFBES19MSUNFTlNFID0gXApAQCAtNzQsMTQgKzc0LDExIEBAIGlmbmVxICgkKERQREtfQVBQUyks
KQogICBlbmRpZgogZW5kaWYKIAotaWZlcSAoJChCUjJfUEFDS0FHRV9EUERLX1RFU1RTKSx5KQot
RFBES19DT05GX09QVFMgKz0gLUR0ZXN0cz10cnVlCi1lbHNlCi1EUERLX0NPTkZfT1BUUyArPSAt
RHRlc3RzPWZhbHNlCi1lbmRpZgotCi1pZmVxICgkKEJSMl9QQUNLQUdFX0xJQkJTRCkseSkKLURQ
REtfREVQRU5ERU5DSUVTICs9IGxpYmJzZAorIyBUaGUgdW5pdCB0ZXN0cyBhcmUgYnVpbHQgYXMg
dGhlICJ0ZXN0IiBhcHBsaWNhdGlvbgoraWZuZXEgKCQoQlIyX1BBQ0tBR0VfRFBES19URVNUUyks
eSkKKyAgaWZuZXEgKCQoRFBES19BUFBTKSxub25lKQorICAgIERQREtfQ09ORl9PUFRTICs9IC1E
ZGlzYWJsZV9hcHBzPSd0ZXN0JworICBlbmRpZgogZW5kaWYKIAogaWZlcSAoJChCUjJfUEFDS0FH
RV9KQU5TU09OKSx5KQotLSAKMi40My4wCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJv
b3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxk
cm9vdAo=
