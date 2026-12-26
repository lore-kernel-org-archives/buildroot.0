Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B45606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AdAvjVL7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXDlHRot
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB70D4065E;
	Sat, 26 Dec 2026 10:15:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WbVWZFtk7mYW; Sat, 26 Dec 2026 10:15:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8213B4066C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798280156;
	b=CMrYDylP96nVk2F88a1GcvVud/ex7FZNEJ9dHvaKuDJgV5SiwOFhv4LyN6J7J3B3h03I
	 l5kNcLNAca+GtxBc1MAAGymIeokJFa7DighuHa3tYMjwaC9Q+ykdgWR8fSAW1ys6kOX+5
	 4u4h2+O1S2BF8kOdLn0sQ7QtgioT0oqbgI/LgdV8+UmHS1vftvhYKmwjF3Ky04T3akwAe
	 PsjTVlydEF5oBsmqgLDOxlkgrBS87/KKbNyY8BDTTOKQC1mPX/ew5SpE648QcEvYxCd4s
	 g/Qs7/62AYEgMCIISKTsx1LIbDFN1IivJNKnK/zTgYx64XWhkGv6xnnVqICpdN2MHiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798280156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PnGTEWrdeiwJslPSMn7+pX/guPaaR6uq+FMjHm2cJQo=;
	b=p/7tL5jLxo200xc4KsGK+DfQhJHR74mVlUPEy568Em59g7bmtjG3Znd0xlH6r7n3BKt9
	 airdZLKTyD9V3Kcnfw00nE2FXmnRzZzqTygeEJpr+Z2Zi1DHIdyJl+CpUwt7GNlb7zMME
	 556pxqLpJn43SJrAb20mG4EUZ6EJppNSVjNdtkhuskHoaogP2C+jVuPjzV4VwvC6BOhOB
	 blpPKHVbGLZXTM8O6e3dqZYqXf61GFaFmx0EyKC97B0LZhjJlOgxfUVHakLndNFxtuQUM
	 FDIDR4TFu8jdRRVEjb3IvxRNFxmk57by87fpNGMmmGI7HTj6lJhEW24oTVJQrC81O1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798280156;
	bh=PnGTEWrdeiwJslPSMn7+pX/guPaaR6uq+FMjHm2cJQo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AdAvjVL7fX+zy06fmQZrwZ923yYpwZRkmrmoLNH95UhVOcidZ8qTOITyufY3NETPE
	 gCwfFtaivbX+Xd4RZd4XKrGeoyeK8yCH7YDr3olrlu8ej85bVCY+QcQ3EEuopvl21E
	 BG3ie3ydBcDFSPNMJ5DPRwpo2afEODODurW10QXMK/R+8fgVTK4n4DEDXCdmn4c5AW
	 Wb3Sla82EqBZZ5atk8zBOjf0yF3IetCiNdQ28jhNn0rtsQJAYTJ20Pvo+N6qsOmO/x
	 dZ9hhAyBm37AmoIXdL7qNIn4MpwYASMFBNhpS+7Nh5ZV0jXFwo76vhyQnO8ndAheHR
	 oZTg9+wD8hTIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8213B4066C;
	Sat, 26 Dec 2026 10:15:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DE6422B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 701F780D0F
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WEsWsnIvfxeB for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:15:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4705980C92
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VXDlHRot
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4705980C92
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:15:51 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so27939075e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798280150; x=1798884950; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Y2DC4vqtl2AEqeC1N+fu0l6FiLLzCpPODle4ujD+kug=;
 b=VXDlHRot9N/gj4ufNIgYB4J+gSaXRLP57F8w5aVDLAYdI24WuBSWeLFM+twrV92Yte
 zNfjnVrwMzAuyUsrCQEALbxGpMiXT5iGRwAbG5Fz2AfknaTU4r+ecaaz0PJeBukU8L6L
 KUpObffYI3CCQUXg6ZmwY89+lVwsCs8O3KqaOhzo8TB9Hd7gmy2O7+FdxazgoSiP9UIH
 iSxJ+wtlX+CPTCmGNjv1gBgxfpgBKH1UqhmRaNA5csStrmqD66S6xxKr+ETWahG8fbsQ
 Xx/SB2r0ZUS9G8khG2r6zI1ZVo78BD1/+xlhIVHYxhsca52/sO1GJJCJEhcjBp4muxWM
 eD6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798280150; x=1798884950;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y2DC4vqtl2AEqeC1N+fu0l6FiLLzCpPODle4ujD+kug=;
 b=XalrS2YvRhHLLABE0rL0Z13Jr6ZIt2W3qbQKuJx/NhZYk8CfZ2wAk/qRXLPLNVTdu4
 3NtPQviRea+82msl58TGIdfyspzHPBVXRz9el0q2lOebL2QBPccyx6IRLEgCaBqXcMHU
 9GteCTKVe4awFsNnsJ8PB/q5VVMnYopwVhPyYqaXunlfQaWt1mNQqLPkr+R2XYcIyb/T
 gEPbSRtGHqgYsND0FnJpoluEuUHWTBcTT0QnsDc8Cll/AwdlvTxf7sNs6WRQvQnIlPHW
 f563OVo9gJCviZzdf84vzoe1uaV8oMyH93BECfrDBQlo92ToPDZr3A4795s0Sx3tXeGN
 uf2Q==
X-Gm-Message-State: AB4q+uGW1YuILMc07Yf2yMCfjU8vx9BrGIPBz0+iEkHK+70v6u1O3LpN
 VhloU4Fj9L1TCy8MQyH0hh+qmAivPWSFFRlA8KBCwh7uZZ598wKhEJW57RYjh9Vx
X-Gm-Gg: AZFdTZfPdahYcWtrdLXQ5/v3iFPiiRXBSQV1ZMe7hb5BmJ9rAs5on071uqNuDa0PB3Y
 Nqa2a8Ul4sjU3JrX1Y29EelxxSvAqERzgn+qmJY+kp/AW9pqT0DFW5l/c0bq9mvAzlDvmHx/BHW
 Qeo0rfQ0FzujmOXshhCTNYjQpi0ob8NqzfZSw3pmHB6TEsZtlhNyaVk4YRaUB+GxFq3gEgsJKc3
 cO+OFUifBHOnYrcvRf/u3i3sqkDnfXaFd+s9fKtlL83KYIaaYc4QyAdDs4TuA+RmqbkncpVBpeG
 oGwhH39ApH6QD7lXo9waRAO2iEFZnGCOrPFBk7gZd41oS6IzJ1gz1vFzlrwCXFlg/d+2nuAHLiO
 +D0s/C7a5Hi6VlUXEutwtkypgq9/vgNHAB7lsK61ghbupiwoMnJCzmCQceGbxI9oUH4j1d1fDtS
 2KHRUWn1KACeO2Mhn0+mIwJm3y/c1LTcHOsMG1mMzZx8McHD8WvHw2eh5HW6Jevt8SCGLl/lvEH
 kTAE0z2p+7aYnL93eUiiWEJhe8jMvJlIzrsz+1qDDL42sjOk+pXfATDlCDk0hwXnaeAPfc6RfHV
 STYPNA66urzGNoUY3aOnmZZsbyDY/TIE08qrFDbIhtZienm/+pBBx6xifvdM3jFVvi34Yt2Z
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bdcf8bfc8amr227685175e9.17.1798280150104; 
 Sat, 26 Dec 2026 02:15:50 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm417583555e9.2.2026.12.26.02.15.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:15:49 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Edgar Bonet <bonet@grenoble.cnrs.fr>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 11:15:44 +0100
Message-ID: <20261226101546.1825605-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
References: <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
 <20261226101546.1825605-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 3/4] boot/at91bootstrap3: drop the patch for
 3.10.3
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tm8gZGVmY29uZmlnIHVzZXMgQVQ5MUJvb3RzdHJhcCAzLjEwLjMgYW55bW9yZS4gVGhlIHNhbWUg
YnVpbGQgZml4IGZvcgpHQ0MgMTUgaXMgYWxyZWFkeSB0aGVyZSBmb3IgMy4xMC40LgoKU2lnbmVk
LW9mZi1ieTogQW5nZWxvIENvbXBhZ251Y2NpIDxhbmdlbG8uY29tcGFnbnVjY2lAZ21haWwuY29t
PgotLS0KQ2hhbmdlcyB2MyAtPiB2NDoKICAtIHJld29yZCB0aGUgY29tbWl0IG1lc3NhZ2UKCkNo
YW5nZXMgdjIgLT4gdjM6CiAgLSBub25lCgpDaGFuZ2VzIHYxIC0+IHYyOgogIC0gbm9uZQoKIC4u
LmNvbmRpdGlvbmFsbHktZGVmaW5lLWJvb2wtZmFsc2UtYW5kLS5wYXRjaCB8IDQ3IC0tLS0tLS0t
LS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA0NyBkZWxldGlvbnMoLSkKIGRlbGV0ZSBtb2Rl
IDEwMDY0NCBib290L2F0OTFib290c3RyYXAzL3YzLjEwLjMvMDAwMS1pbmNsdWRlLXR5cGVzLmgt
Y29uZGl0aW9uYWxseS1kZWZpbmUtYm9vbC1mYWxzZS1hbmQtLnBhdGNoCgpkaWZmIC0tZ2l0IGEv
Ym9vdC9hdDkxYm9vdHN0cmFwMy92My4xMC4zLzAwMDEtaW5jbHVkZS10eXBlcy5oLWNvbmRpdGlv
bmFsbHktZGVmaW5lLWJvb2wtZmFsc2UtYW5kLS5wYXRjaCBiL2Jvb3QvYXQ5MWJvb3RzdHJhcDMv
djMuMTAuMy8wMDAxLWluY2x1ZGUtdHlwZXMuaC1jb25kaXRpb25hbGx5LWRlZmluZS1ib29sLWZh
bHNlLWFuZC0ucGF0Y2gKZGVsZXRlZCBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDM1MmMxYzBhNDMu
LjAwMDAwMDAwMDAKLS0tIGEvYm9vdC9hdDkxYm9vdHN0cmFwMy92My4xMC4zLzAwMDEtaW5jbHVk
ZS10eXBlcy5oLWNvbmRpdGlvbmFsbHktZGVmaW5lLWJvb2wtZmFsc2UtYW5kLS5wYXRjaAorKysg
L2Rldi9udWxsCkBAIC0xLDQ3ICswLDAgQEAKLUZyb20gOTA4YzY1Njc4ODY3NTY1YTkzNGVhNWE5
NjdiZmU3ZTIwNGQxY2NhZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKLUZyb206IEVkZ2FyIEJv
bmV0IDxib25ldEBncmVub2JsZS5jbnJzLmZyPgotRGF0ZTogV2VkLCAyNSBKdW4gMjAyNSAxMTox
Mzo0MyArMDIwMAotU3ViamVjdDogW1BBVENIXSBpbmNsdWRlL3R5cGVzLmg6IGNvbmRpdGlvbmFs
bHkgZGVmaW5lIGJvb2wsIGZhbHNlIGFuZCB0cnVlCi1NSU1FLVZlcnNpb246IDEuMAotQ29udGVu
dC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04Ci1Db250ZW50LVRyYW5zZmVyLUVuY29k
aW5nOiA4Yml0Ci0KLWluY2x1ZGUvdHlwZXMuaCB0eXBlZGVmcyDigJhib29s4oCZIGFuZCBtYWNy
by1kZWZpbmVzIOKAmGZhbHNl4oCZIGFuZCDigJh0cnVl4oCZLgotSG93ZXZlciwgc2luY2UgQzIz
LCB0aGVzZSBhcmUgcHJlZGVmaW5lIGtleXdvcmRzLiBBcyBDMjMgaXMgdGhlIGRlZmF1bHQKLUMg
ZGlhbGVjdCBmb3IgR0NDIDE1LCBidWlsZGluZyB3aXRoIHRoaXMgY29tcGlsZXIgZmFpbHMgd2l0
aDoKLQotICAgIGluY2x1ZGUvdHlwZXMuaDoyMzoyMzogZXJyb3I6IOKAmGJvb2zigJkgY2Fubm90
IGJlIGRlZmluZWQgdmlhIOKAmHR5cGVkZWbigJkKLSAgICAgICAyMyB8IHR5cGVkZWYgdW5zaWdu
ZWQgY2hhciBib29sOwotICAgICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgIF5+fn4KLSAg
ICBpbmNsdWRlL3R5cGVzLmg6MjM6MjM6IG5vdGU6IOKAmGJvb2zigJkgaXMgYSBrZXl3b3JkIHdp
dGgg4oCYLXN0ZD1jMjPigJkgb253YXJkcwotCi1GaXggdGhpcyBidWlsZCBmYWlsdXJlIGJ5IG9u
bHkgZGVmaW5pbmcg4oCYYm9vbOKAmSwg4oCYZmFsc2XigJkgYW5kIOKAmHRydWXigJkgb24gQwot
ZGlhbGVjdHMgb2xkZXIgdGhhbiBDMjMuCi0KLVVwc3RyZWFtOiBodHRwczovL2dpdGh1Yi5jb20v
bGludXg0c2FtL2F0OTFib290c3RyYXAvcHVsbC8xODgKLVtFZGdhcjogYmFja3BvcnQgdG8gdjMu
MTAuM10KLQotU2lnbmVkLW9mZi1ieTogRWRnYXIgQm9uZXQgPGJvbmV0QGdyZW5vYmxlLmNucnMu
ZnI+Ci0tLS0KLSBpbmNsdWRlL3R5cGVzLmggfCAzICsrKwotIDEgZmlsZSBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKykKLQotZGlmZiAtLWdpdCBhL2luY2x1ZGUvdHlwZXMuaCBiL2luY2x1ZGUvdHlw
ZXMuaAotaW5kZXggMTI0NmE0ZGYuLjJjMWE0MWNmIDEwMDY0NAotLS0tIGEvaW5jbHVkZS90eXBl
cy5oCi0rKysgYi9pbmNsdWRlL3R5cGVzLmgKLUBAIC00Miw4ICs0MiwxMSBAQCB0eXBlZGVmIHNp
Z25lZCBsb25nIGxvbmcgczY0OwotIHR5cGVkZWYgdW5zaWduZWQgbG9uZyBzaXplX3Q7Ci0gdHlw
ZWRlZiBzaWduZWQgbG9uZyBzc2l6ZV90OwotIAotKy8qIGJvb2wsIGZhbHNlIGFuZCB0cnVlIGFy
ZSBwcmVkZWZpbmVkIHNpbmNlIEMyMy4gKi8KLSsjaWYgX19TVERDX1ZFUlNJT05fXyA8IDIwMjMx
MUwKLSB0eXBlZGVmIHVuc2lnbmVkIGNoYXIgYm9vbDsKLSAjZGVmaW5lIGZhbHNlCTBVCi0gI2Rl
ZmluZSB0cnVlCTFVCi0rI2VuZGlmCi0gCi0gI2VuZGlmIC8qIFRZUEVTX0hfICovCi0tLSAKLTIu
NDMuMAotCi0tIAoyLjUzLjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcK
aHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
