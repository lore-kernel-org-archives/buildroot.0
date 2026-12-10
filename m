Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EA9606A32D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 03:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LSfHucV7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjBRT4je
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66ABD81F1A;
	Thu, 10 Dec 2026 03:49:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RSrUj9DJa1Ju; Thu, 10 Dec 2026 03:49:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58BDE8127F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796874553;
	b=iGlbk+Rrx21AoA7uQIScpabOOzZOfldudCbMbc6eM5+JL4GzOLK7Rl8FJkVqIP4Ljtec
	 EfZnP9wmh2xE3yypoEz4+NWn5PdipGboVzSsbBExUoRM8a2oPqdtKBrHBXfBxCrrij1Pc
	 NrWmlYFiqHzCNTnAsBBJfX99riGrFQYh5x+nhlQLPafDXkz+UARAgzAc+tk/ehIGevqRP
	 LSm0k5X2y0xv6E9HJBUWtHJqnvsCiA3Ikt0b4wyCXFxRLym7hcSfFR0HVbEBSMBp6a4zH
	 OJMRJ02T573HhbhDdO6edQJs8lfZ9Dr9beIVIQ3pT2EJdBzQ0galmpTY9pMPV2INPrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796874553;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pbTxKTPbfUKWS+/2Y5OM9duOAmUprdaJHTXp1zj6hNg=;
	b=h3zqnlbbw+ZWjkhNQQJs9AyZqGndQAAEWHF08A0bLvP5NTWQTdIpyOYmFnAtFX22iJi7
	 7dP6dtoZIr8z2PlTocP+HnNY0YQ3bl9PTA6rSGDZGH6RKAsRsY6V5YqFlJrwxBLi2SfL6
	 kqTXaqI2cuP6/P3x4qA/Cq8ZvqOYx/RXGV6U0kJMuvzdPeQh8LOxIAqZJL8yz7vEW00Hz
	 WU0bZMCjueSX4hFh3MlxKu8oH92Jl/blfCmwY0ezA9Ayq3qz9EuufBNujbaD3/G/9CcC/
	 YVw4rVJno2UAlK715C3b3xzIzdMydS41PiAFxbvDE+Lfim6zItAY8OSQxq9PCZuNilA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796874553;
	bh=pbTxKTPbfUKWS+/2Y5OM9duOAmUprdaJHTXp1zj6hNg=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=LSfHucV7soLjKk1V3rN1R6fc71ZeLAvgWHYKlHd6uVMwQPAwxY3Kud6SfDdygKGSv
	 11Zo075AeB9kTCMaXHQsSXmL1vGcsa+qBecsJhcOcOTHqpM4rCxx59yibOep0fCFW4
	 0g4Qvono8BK+DU+OY1ZP5+E7KJavkTv2Nv6T7qDsHKJsmDRhcSE0FCqVYpvT43feCA
	 xUjRvtNyjCt86HTKi1T7QF0k/48c8QsOe2amcIC1kx6owlxULn507JT4wpYpZYYKV3
	 pizpY9a72kPvYl6M1llTC77KXHP8NgdFnyOjtq1a+rQ2WIWgQgZWjuxIvB8TExFYV5
	 1McPi488nfR4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58BDE8127F;
	Thu, 10 Dec 2026 03:49:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C533762
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 32B2C6079F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2DUemeFwMnzL for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 03:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B1DE6061B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com;
 envelope-from=dylan.bespalko@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tjBRT4je
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com
 [IPv6:2607:f8b0:4864:20::1233])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5B1DE6061B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 03:49:10 +0000 (UTC)
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so2398065c88.0
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 19:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796874550; x=1797479350; darn=buildroot.org;
 h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
 :from:content-transfer-encoding:content-type:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o2YdNCYQNFtWmvclDtGXhArOVbnl84yW72d7Ww3N/bY=;
 b=tjBRT4jeXuOAcKX3hxOXSWc5su2GNz+6IMmE3/D8vFE7oYS0SnCguoR0gUMy+rOQ11
 Y/+E3Wv6qzYYZo7bSUb2DscHucW6GUSdpaosgQj9H1dbnp/QNGQeXDB6VHknMdZbiUsc
 cUjHX798tskEXY9htZUFdvf7m4LwqSWQTAtuMJmG5ez3YSI0Hkl1gQs/r5iN6vDI+9gc
 BqcJVon2L6IThSyProQECxOh78JTqU1reDr61+Bh5NJ3nLDwuCeNs1jr2iQxOKG39Jju
 u8US1f2EZujstWwKgkgcKzzwdjG1U/04RzFeAEh/wYV6RUWigowZb3ikmcvX2OT+nZkz
 6cxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796874550; x=1797479350;
 h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
 :from:content-transfer-encoding:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o2YdNCYQNFtWmvclDtGXhArOVbnl84yW72d7Ww3N/bY=;
 b=xGQsdnBlervY5S5Bp0viPruRdj2r2NuqAu2tnIjEI/DQ44SfdXbT0vhbmdZ0WFWeRM
 iCASV4rqslOhdQgDAhd9pF47X5m//MXBl9tkKhbu2zMrSLaAidHmLxv+pNftytzPDKa+
 ttptxmTOuStjcx5DgITz+69da5LIltvqGssKAACQvKOUXDAN3ElT+fMmF9AX7iwGUUtT
 B/HtLHQVt8jjq/3OrHLPiITouDxndbRiMt3pzMWeRWvXdjaah++UrfcGSYhBQjTewCFv
 p/TFR6VKnWkOu2vy1jj+D8czKVIvH8PrH+HuOO2M4P5mycb2xfOb7PACBCqnKKXcp4gP
 4DvQ==
X-Gm-Message-State: APuU4Z8zWWNUT/eaz8qM5WZEXUlqVwjr2s7JMVbeWCJ97ppN+PWDwB+Q
 zQ28VTmuz/mMhVR3suC1d0dAt8LMNJ+QQwLygWqSivUgMCMQw3L2liEu
X-Gm-Gg: AZFdTZcvIgKyO573wbKynqmE+i3+0s3r1Xlpva97wf1Bt1FgUnGHx6Uk5XH+ZldBbvr
 /RWcJOKxn39jKohL/MFOzUc4hKp+IIv4kWprbCMNn3jCoQ0aetEW6Q/3ZNM6Ku2k6KfQW0cR2iF
 UeTKACp9ygt6eWbPJS8Plvl+AzCMFocixWEJKbB7eDKUx2Qs/caw/C3IzL/fjT54n6d5C/o1xUY
 9zFn0Fkwr6QBkyZ+K9T7bFg33++cH+CxxFXj5lOLby73OAh7L36IIP1CMCKiz6voJgV+BmWAvym
 /L9EfSZ6xUASiCAnYztVry+AhWqv6phe/zvx0qBQ3iZmosK9dsJ3N5By2YdAptFE5KnZi1jj6w6
 pxe5FObIbFj/3HPSfvLWkYAAMYXz8paXs66vRqbuHxyYapSnU+22BFDgHpPraeWA/hJAPJx60lw
 PU1C1/C2vh6ZH0kUitq85XTja833gzXo4/hUvgG0XNX1d577qbCEWiPVuTpfrrxt90XD+8P3oqU
 ylSPHKyiJUEXv0/ra2pSqcqOF9nm9xHvhzcUw+rMoW2vNObkCZexGXeJjwSLTc3abyIXpOMrTvG
 MDrYr8sZzfZhUaTMMBJFgFrbnGmDLhV2VYEdiPyEXuzmIkkUFNgWQCAaRhP8Kp8P
X-Received: by 2002:a05:701b:450a:10b0:1b5:9d8b:fc85 with SMTP id
 a92af1059eb24-1b5fe863c6fmr3482661c88.30.1796874550031; 
 Wed, 09 Dec 2026 19:49:10 -0800 (PST)
Received: from smtpclient.apple ([2600:383:7c0:4184:d829:827e:517c:9b21])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6bacesm14813818eec.13.2026.12.09.19.49.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 19:49:09 -0800 (PST)
From: Dylan Bespalko <dylan.bespalko@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Wed, 9 Dec 2026 19:48:58 -0800
Message-Id: <7DD667AD-C723-4BAE-A534-C734902A3835@gmail.com>
References: <20261209105712.154171-6-angelo.compagnucci@gmail.com>
In-Reply-To: <20261209105712.154171-6-angelo.compagnucci@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
X-Mailer: iPhone Mail (24B156)
Subject: Re: [Buildroot] [PATCH v6 5/5] support/testing: add
 python-matplotlib runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_DEVICE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5nZWxvLAoKSSBkb27igJl0IG1pbmQgaWYgeW91IHJlbW92ZSBtZSBmcm9tIHRoZSBERVZF
TE9QRVJTLiBJ4oCZbSB0aWVkIGRvd24gdW50aWwgQ2hyaXN0bWFzLCBidXQgSSB3aWxsIHJldmll
dyB5b3VyIHdvcmsgdGhlbi4gCgpUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uLiAKCkR5
bGFuCgo+IE9uIERlYyA5LCAyMDI2LCBhdCAyOjU34oCvQU0sIEFuZ2VsbyBDb21wYWdudWNjaSA8
YW5nZWxvLmNvbXBhZ251Y2NpQGdtYWlsLmNvbT4gd3JvdGU6Cj4gCj4g77u/VGhlIHRlc3QgdXNl
cyB0aGUgc2FtZSBjb25maWd1cmF0aW9uIGFzIHRoZSBweXRob24tcHlzaWRlNiB0ZXN0OiBRdDYK
PiB3aXRoIHRoZSBvZmZzY3JlZW4gcGxhdGZvcm0sIG9uIGFuIEFhcmNoNjQgbWFjaGluZS4gSXQg
Y2hlY2tzIHR3bwo+IGJhY2tlbmRzIG9mIG1hdHBsb3RsaWI6Cj4gCj4gLSBBZ2csIHRoZSBkZWZh
dWx0IG9uZSwgd2hpY2ggZHJhd3MgdG8gUE5HIGFuZCBTVkcgZmlsZXM7Cj4gLSBRdEFnZywgdGhl
IFF0IGJhY2tlbmQsIHdoaWNoIG11c3QgZmluZCB0aGUgUHlTaWRlNiBiaW5kaW5ncy4KPiAKPiBT
aWduZWQtb2ZmLWJ5OiBBbmdlbG8gQ29tcGFnbnVjY2kgPGFuZ2Vsby5jb21wYWdudWNjaUBnbWFp
bC5jb20+Cj4gLS0tCj4gQ2hhbmdlcyB2NSAtPiB2NjoKPiAgLSBObyBjaGFuZ2UKPiAKPiBDaGFu
Z2VzIHY0IC0+IHY1Ogo+ICAtIE5ldyBwYXRjaDogYSBydW50aW1lIHRlc3Qgb2YgbWF0cGxvdGxp
YiB3aXRoIFF0NiwgYmFzZWQgb24gdGhlCj4gICAgcHl0aG9uLXB5c2lkZTYgdGVzdC4gSXQgd2Fz
IGFscmVhZHkgaW4gdGhlIHNlY29uZCB2NCwgc2VudCBieQo+ICAgIG1pc3Rha2UKPiAKPiBERVZF
TE9QRVJTICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgMiArCj4gLi4uL3Rl
c3RzL3BhY2thZ2Uvc2FtcGxlX3B5dGhvbl9tYXRwbG90bGliLnB5IHwgMzkgKysrKysrKysrKysr
KysrCj4gLi4uL3Rlc3RzL3BhY2thZ2UvdGVzdF9weXRob25fbWF0cGxvdGxpYi5weSAgIHwgNDgg
KysrKysrKysrKysrKysrKysrKwo+IDMgZmlsZXMgY2hhbmdlZCwgODkgaW5zZXJ0aW9ucygrKQo+
IGNyZWF0ZSBtb2RlIDEwMDY0NCBzdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2FnZS9zYW1wbGVf
cHl0aG9uX21hdHBsb3RsaWIucHkKPiBjcmVhdGUgbW9kZSAxMDA2NDQgc3VwcG9ydC90ZXN0aW5n
L3Rlc3RzL3BhY2thZ2UvdGVzdF9weXRob25fbWF0cGxvdGxpYi5weQo+IAo+IGRpZmYgLS1naXQg
YS9ERVZFTE9QRVJTIGIvREVWRUxPUEVSUwo+IGluZGV4IDRjZjVjZTI0ZjQuLjY4ODA2YTA2NjYg
MTAwNjQ0Cj4gLS0tIGEvREVWRUxPUEVSUwo+ICsrKyBiL0RFVkVMT1BFUlMKPiBAQCAtMjcwLDcg
KzI3MCw5IEBAIEY6ICAgIHBhY2thZ2Uvc3NoZ3VhcmQvCj4gRjogICAgcGFja2FnZS9zdW53YWl0
Lwo+IEY6ICAgIHBhY2thZ2Uvc3lzZGlnLwo+IEY6ICAgIHBhY2thZ2UvdXRoYXNoLwo+ICtGOiAg
ICBzdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2FnZS9zYW1wbGVfcHl0aG9uX21hdHBsb3RsaWIu
cHkKPiBGOiAgICBzdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2FnZS9zYW1wbGVfcHl0aG9uX3B5
c2lkZTYucHkKPiArRjogICAgc3VwcG9ydC90ZXN0aW5nL3Rlc3RzL3BhY2thZ2UvdGVzdF9weXRo
b25fbWF0cGxvdGxpYi5weQo+IEY6ICAgIHN1cHBvcnQvdGVzdGluZy90ZXN0cy9wYWNrYWdlL3Rl
c3RfcHl0aG9uX3B5c2lkZTYucHkKPiBGOiAgICBzdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2Fn
ZS90ZXN0X3F0Ni5weQo+IEY6ICAgIHN1cHBvcnQvdGVzdGluZy90ZXN0cy9wYWNrYWdlL3Rlc3Rf
cXQ2Lwo+IGRpZmYgLS1naXQgYS9zdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2FnZS9zYW1wbGVf
cHl0aG9uX21hdHBsb3RsaWIucHkgYi9zdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2FnZS9zYW1w
bGVfcHl0aG9uX21hdHBsb3RsaWIucHkKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAw
MDAwMDAwMDAuLmJlYjg0ZGE2ODAKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvc3VwcG9ydC90ZXN0
aW5nL3Rlc3RzL3BhY2thZ2Uvc2FtcGxlX3B5dGhvbl9tYXRwbG90bGliLnB5Cj4gQEAgLTAsMCAr
MSwzOSBAQAo+ICtpbXBvcnQgb3MKPiArCj4gK2ltcG9ydCBtYXRwbG90bGliCj4gKwo+ICsKPiAr
ZGVmIHBsb3QobmFtZSk6Cj4gKyAgICBpbXBvcnQgbWF0cGxvdGxpYi5weXBsb3QgYXMgcGx0Cj4g
KyAgICBmaWcsIGF4ID0gcGx0LnN1YnBsb3RzKCkKPiArICAgIGF4LnBsb3QoWzEsIDIsIDNdLCBb
MSwgNCwgOV0pCj4gKyAgICBmaWcuY2FudmFzLmRyYXcoKQo+ICsgICAgZmlnLnNhdmVmaWcobmFt
ZSkKPiArICAgIGFzc2VydCBvcy5wYXRoLmdldHNpemUobmFtZSkgPiAwCj4gKyAgICByZXR1cm4g
ZmlnCj4gKwo+ICsKPiArZGVmIHRlc3RfYWdnKCk6Cj4gKyAgICAjIFRoZSBkZWZhdWx0IGJhY2tl
bmQsIHdpdGggbm8gZGlzcGxheQo+ICsgICAgbWF0cGxvdGxpYi51c2UoIkFnZyIpCj4gKyAgICBm
aWcgPSBwbG90KCIvdG1wL3Bsb3QucG5nIikKPiArICAgIGFzc2VydCB0eXBlKGZpZy5jYW52YXMp
Ll9fbmFtZV9fID09ICJGaWd1cmVDYW52YXNBZ2ciCj4gKyAgICBwbG90KCIvdG1wL3Bsb3Quc3Zn
IikKPiArCj4gKwo+ICtkZWYgdGVzdF9xdGFnZygpOgo+ICsgICAgIyBXaXRob3V0IERJU1BMQVks
IG1hdHBsb3RsaWIgdGFrZXMgdGhlIHN5c3RlbSBmb3IgaGVhZGxlc3MsIGFuZAo+ICsgICAgIyBy
ZWZ1c2VzIHRoZSBRdCBiYWNrZW5kLiBXaXRoIGEgUUFwcGxpY2F0aW9uIHJ1bm5pbmcsIGl0IGFj
Y2VwdHMgaXQuCj4gKyAgICBmcm9tIFB5U2lkZTYuUXRXaWRnZXRzIGltcG9ydCBRQXBwbGljYXRp
b24KPiArICAgIGFwcCA9IFFBcHBsaWNhdGlvbihbXSkKPiArICAgIG1hdHBsb3RsaWIudXNlKCJR
dEFnZyIpCj4gKyAgICBmcm9tIG1hdHBsb3RsaWIuYmFja2VuZHMucXRfY29tcGF0IGltcG9ydCBR
VF9BUEkKPiArICAgIGFzc2VydCBRVF9BUEkgPT0gIlB5U2lkZTYiCj4gKyAgICBmaWcgPSBwbG90
KCIvdG1wL3Bsb3QtcXQucG5nIikKPiArICAgIGFzc2VydCB0eXBlKGZpZy5jYW52YXMpLl9fbmFt
ZV9fID09ICJGaWd1cmVDYW52YXNRVEFnZyIKPiArICAgIFFBcHBsaWNhdGlvbi5zaHV0ZG93bihh
cHApCj4gKwo+ICsKPiAraWYgX19uYW1lX18gPT0gIl9fbWFpbl9fIjoKPiArICAgIHRlc3RfYWdn
KCkKPiArICAgIHRlc3RfcXRhZ2coKQo+IGRpZmYgLS1naXQgYS9zdXBwb3J0L3Rlc3RpbmcvdGVz
dHMvcGFja2FnZS90ZXN0X3B5dGhvbl9tYXRwbG90bGliLnB5IGIvc3VwcG9ydC90ZXN0aW5nL3Rl
c3RzL3BhY2thZ2UvdGVzdF9weXRob25fbWF0cGxvdGxpYi5weQo+IG5ldyBmaWxlIG1vZGUgMTAw
NjQ0Cj4gaW5kZXggMDAwMDAwMDAwMC4uZGUwN2MxOTc1Ygo+IC0tLSAvZGV2L251bGwKPiArKysg
Yi9zdXBwb3J0L3Rlc3RpbmcvdGVzdHMvcGFja2FnZS90ZXN0X3B5dGhvbl9tYXRwbG90bGliLnB5
Cj4gQEAgLTAsMCArMSw0OCBAQAo+ICtpbXBvcnQgb3MKPiArCj4gK2Zyb20gdGVzdHMucGFja2Fn
ZS50ZXN0X3B5dGhvbiBpbXBvcnQgVGVzdFB5dGhvblBhY2thZ2VCYXNlCj4gKwo+ICsKPiArIyBn
aXRsYWItcnVubmVyOiAyeGxhcmdlCj4gK2NsYXNzIFRlc3RQeXRob25QeTNNYXRwbG90bGliUXQ2
KFRlc3RQeXRob25QYWNrYWdlQmFzZSk6Cj4gKyAgICBfX3Rlc3RfXyA9IFRydWUKPiArICAgICMg
VGhlIHNhbWUgY29uZmlndXJhdGlvbiBhcyB0aGUgcHl0aG9uLXB5c2lkZTYgdGVzdDoKPiArICAg
ICMgLSBBYXJjaDY0LCB0byBoYXZlIG1vcmUgdGhhbiAyNTYgTUIgb2YgbWVtb3J5Owo+ICsgICAg
IyAtIGFuIGV4dDQgcm9vdCBmaWxlc3lzdGVtIG9uIGEgdmlydGlvIGRpc2ssIG5vdCBhIGNwaW8g
aW5pdHJkLgo+ICsgICAgIyAgIFRoZSBpbWFnZSBpcyBiaWcsIGFuZCB0aGlzIHNhdmVzIG1lbW9y
eS4KPiArICAgIGNvbmZpZyA9IFwKPiArICAgICAgICAiIiIKPiArICAgICAgICBCUjJfYWFyY2g2
ND15Cj4gKyAgICAgICAgQlIyX1RPT0xDSEFJTl9FWFRFUk5BTD15Cj4gKyAgICAgICAgQlIyX1RB
UkdFVF9HRU5FUklDX0dFVFRZX1BPUlQ9InR0eUFNQTAiCj4gKyAgICAgICAgQlIyX0xJTlVYX0tF
Uk5FTD15Cj4gKyAgICAgICAgQlIyX0xJTlVYX0tFUk5FTF9DVVNUT01fVkVSU0lPTj15Cj4gKyAg
ICAgICAgQlIyX0xJTlVYX0tFUk5FTF9DVVNUT01fVkVSU0lPTl9WQUxVRT0iNi4xLjgxIgo+ICsg
ICAgICAgIEJSMl9MSU5VWF9LRVJORUxfVVNFX0NVU1RPTV9DT05GSUc9eQo+ICsgICAgICAgIEJS
Ml9MSU5VWF9LRVJORUxfQ1VTVE9NX0NPTkZJR19GSUxFPSJib2FyZC9xZW11L2FhcmNoNjQtdmly
dC9saW51eC5jb25maWciCj4gKyAgICAgICAgQlIyX1BBQ0tBR0VfTUVTQTNEPXkKPiArICAgICAg
ICBCUjJfUEFDS0FHRV9NRVNBM0RfR0FMTElVTV9EUklWRVJfU09GVFBJUEU9eQo+ICsgICAgICAg
IEJSMl9QQUNLQUdFX01FU0EzRF9PUEVOR0xfRUdMPXkKPiArICAgICAgICBCUjJfUEFDS0FHRV9N
RVNBM0RfT1BFTkdMX0VTPXkKPiArICAgICAgICBCUjJfUEFDS0FHRV9RVDY9eQo+ICsgICAgICAg
IEJSMl9QQUNLQUdFX1FUNkJBU0VfREVGQVVMVF9RUEE9Im9mZnNjcmVlbiIKPiArICAgICAgICBC
UjJfUEFDS0FHRV9QWVRIT04zPXkKPiArICAgICAgICBCUjJfUEFDS0FHRV9QWVRIT05fTUFUUExP
VExJQj15Cj4gKyAgICAgICAgQlIyX1BBQ0tBR0VfUFlUSE9OX01BVFBMT1RMSUJfUVQ9eQo+ICsg
ICAgICAgIEJSMl9UQVJHRVRfUk9PVEZTX0VYVDI9eQo+ICsgICAgICAgIEJSMl9UQVJHRVRfUk9P
VEZTX0VYVDJfND15Cj4gKyAgICAgICAgQlIyX1RBUkdFVF9ST09URlNfRVhUMl9TSVpFPSI1MTJN
Igo+ICsgICAgICAgICMgQlIyX1RBUkdFVF9ST09URlNfVEFSIGlzIG5vdCBzZXQKPiArICAgICAg
ICAiIiIKPiArICAgIHNhbXBsZV9zY3JpcHRzID0gWyJ0ZXN0cy9wYWNrYWdlL3NhbXBsZV9weXRo
b25fbWF0cGxvdGxpYi5weSJdCj4gKyAgICB0aW1lb3V0ID0gNjAKPiArCj4gKyAgICBkZWYgbG9n
aW4oc2VsZik6Cj4gKyAgICAgICAgZHJpdmUgPSBvcy5wYXRoLmpvaW4oc2VsZi5idWlsZGRpciwg
ImltYWdlcyIsICJyb290ZnMuZXh0NCIpCj4gKyAgICAgICAga2VybiA9IG9zLnBhdGguam9pbihz
ZWxmLmJ1aWxkZGlyLCAiaW1hZ2VzIiwgIkltYWdlIikKPiArICAgICAgICBzZWxmLmVtdWxhdG9y
LmJvb3QoYXJjaD0iYWFyY2g2NCIsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgIGtlcm5l
bD1rZXJuLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBrZXJuZWxfY21kbGluZT1bInJv
b3Q9L2Rldi92ZGEgY29uc29sZT10dHlBTUEwIl0sCj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgIG9wdGlvbnM9WyItTSIsICJ2aXJ0IiwgIi1jcHUiLCAiY29ydGV4LWE1NyIsICItbSIsICI1
MTJNIiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIi1kcml2ZSIsIGYi
ZmlsZT17ZHJpdmV9LGlmPXZpcnRpbyxmb3JtYXQ9cmF3Il0pCj4gKyAgICAgICAgc2VsZi5lbXVs
YXRvci5sb2dpbigpCj4gLS0KPiAyLjUzLjAKPiAKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVp
bGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9i
dWlsZHJvb3QK
