Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B648E606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S+5ZgA1W;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Un5UpJxY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B7246065A;
	Sat, 19 Dec 2026 15:08:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vAy0lYSIJNgG; Sat, 19 Dec 2026 15:08:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2425360664
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797692929;
	b=Ir6eWIi3HlGtF1RvGVPKGjxQptsYcdezYrn94axMcNPSxunG2ZM2oMVY1U/FPTi3x9zM
	 Sbv7xSaB9svmoNxujVDeRvuLaHUoFvukHhw5+8DsNUAUnBV4jXfYYZg7MkXcB3SUTjQIk
	 Gwbb2GIP9V1REvzblLBLZrGzsL10aR2ebX7cyzKdp3G6KdeUQ0dGju1ZSd3qF/fiKmtiG
	 4lVN5XniRet8TM0J/WokToqO8lfs186F/eJSjhg9z7nS6liJVITuTppMquBb6CqzH9SfB
	 bu0UbtWP0d5AOGJ5ZPN80OjtdgOFFKh7QZd1av+nIcy3IWidgH5ljNbN0fcRhgHdt5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Transfer-Encoding:
	 Content-Type:Errors-To:Sender;
	bh=OrucFDL9iqYcxQ04YYJj1vrNU1fyE6fdgXey+FVjjsw=;
	b=WhfuGmpgJPjPfG/8rG2//0NDisIzyjrLSSyuoadvs3Y/BX5AyUcyfqRXUTFgAmbW1BVu
	 rL0nXb3jh9AIVxpiQEPxfA6LobN8CwBtl81IQXE6i1hTAbxn8xdtSlwff+4k7SsubzOqW
	 Z7o1kWs7g9LbPWuHmEOHab/DyPbKeuP9PwGKAeLeutnNWMv/Wf35B6Gu3eXHLPELODAOf
	 2b1iqYlV56rKmlYdSrKaMEGVwGoWUo1b6s6PcuBbzHGPw3sBo1EpHzAIV2LHDrNrVFoNu
	 +WvV2XpolZ9k5hz7xa9kbp7kbwxoMdISt0SwVziV/Jdfo9Zyv7AcQMdDD7I2aeJCT1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797692929;
	bh=OrucFDL9iqYcxQ04YYJj1vrNU1fyE6fdgXey+FVjjsw=;
	h=Date:To:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=S+5ZgA1Wo5tSoq+5+zBJDwBeEudGmpTiLQfwpz9imMBId44lqlpQs1KKBRJr0QPzs
	 S82Xyi/0R5YwW/Ck0lMUktZsWZQDqLRzujI8XceTFBivn4PaLbJWUFA+BTUnKjrThb
	 tzYyYhKOCYvdlZf3jqoP8qCgObdm/OJ7D8TaI0zdcz5C76MkBtMrxDSStQbWiiTEw1
	 vyEz4KsndvZXrm9Bz25HMK9jiTfKp7nRJNyWE62m5aMZfqMoSCuQdXY9rXUT9XwXJ3
	 ac1QG46Arzjnh5W7IE43BOsbWtdjgP2a7xwsg5tWgB4UbU7nhCL0IrsMUP8hoqNI2f
	 LM1FK4kbGfvbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2425360664;
	Sat, 19 Dec 2026 15:08:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27265D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:08:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2803400B5
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:08:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RUfUQBynApKx for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:08:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A5EC240063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Un5UpJxY
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A5EC240063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:08:44 +0000 (UTC)
Received: from [192.168.50.196] ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id ew38xXTnwFTWRew38xiynt; Sat, 19 Dec 2026 16:08:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797692922; bh=XVrH3Yta09CEAAMBXqWov3mC7Vkuj+FBZWIrMbDSX6E=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=Un5UpJxYc6ekM58I4ukppuwaNxW71r4/iJNoqTDz/lrMHUttYrz1g4U3vEQw56BTh
 fl1mV2eqmbGD2coTx2li/19L5prGvctG3LyBHmNFKtgSXSDvvn0Q5m3Tmx+0X5SjXc
 vCl9ZHFFJyrWhhQaCazkluv+zaPt+nDgo5FhDadU3zi8OHHXJWRTtmHLcvMjMKA+E5
 VMDXAizwIHBZ5YJLII7zh7WiXFeu++VQjoS3SO5pQmtsZBI4wyuzEM9qWsHW3zkj6z
 7eS47BIYfy0NlQC7TtqWVzt628bD6vDNhftwBtJIx4A7nIxwC4wI4Q6ha4YIIIT6IT
 r5WlpGHkECn9w==
Message-ID: <44f306c6-2d3b-4141-8d03-aa56ed6d1b79@benettiengineering.com>
Date: Sat, 19 Dec 2026 16:08:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
References: <CAMEJZcFoAqW4Ldwp0Z6s-r0utOcu=od4Oc1MhrST2VT2HYoPQQ@mail.gmail.com>
 <BED50414-DCA4-4B65-A3E1-DB4203C77A87@benettiengineering.com>
 <CAMEJZcELYYgFWBguG4DfEFQZt3L6rhPyQTMaxCDi9WE4c1Afmg@mail.gmail.com>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <CAMEJZcELYYgFWBguG4DfEFQZt3L6rhPyQTMaxCDi9WE4c1Afmg@mail.gmail.com>
X-CMAE-Envelope: MS4xfIS/zC3ZmM6Mp0H/yAVZTudDOxhoYLZr3THzCcvlTNVuG/gxxPx5U64Pp2aNMJUg5bhAgkjprqsmQpx4ClKCzz9WTbCDPOSHhFdlp5X2obo/XmqTNPss
 rp3Bq0Paa0CNysu9t1IFp5kD/qa8xb4FbJYo7A252om0ROqn56lbln1wt2i5IZ7rpC3gxEeCg9yaRmthjCQfjGppxZaGy8fHuRIWTeoHhU2wb5+6Ufunufl/
 SigNL3/bhOSeFof0ohYlnX9M4eCnL+Y8ey2+yxUn1snFc+OK8VBfTWYW3bsXnWV2w6nci1hteqRd9dZAEPH353AbnKg6CFETbPxF37x2maaqK8f7Dd7CWJL1
 IM/RoBuxrRJ5hkwMyzt2iPv9GG84KkmNBK3c5jRjYUfQDsrk7Zcmo6Oh5k6ilQl9zeYe8WgdjNtP2bvwtyoVWIgJUtzZvtjaQE83VRKx5FK7wVWQCJitI2Vp
 ipzGIl21Z9u+YozC
Subject: Re: [Buildroot] Removing ne10 from Buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Julien Olivain <ju.o@free.fr>, buildroot@bubu1.eu,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Buildroot <buildroot@buildroot.org>, Romain Naour <romain.naour@gmail.com>,
 Arnout Vandecappelle <arnout@mind.be>, fiona.klute@gmx.de
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFubmUsCgpoYXZlIHlvdSBjb25zaWRlcmVkIHNpbXBseSBmb3JraW5nIHRoZSBwcm9qZWN0
IGludG8geW91ciBwZXJzb25hbCBzcGFjZQphbmQgcmVkaXJlY3QgVVJMIHRvIGl0PwoKSSd2ZSBt
YWRlIG1hbnkgdGltZXMsIGVzcGVjaWFsbHkgd2l0aCBleHRlcm5hbCB3aWZpIGFuZCBtYWxpIGRy
aXZlcnMuCgpCZXN0IHJlZ2FyZHMKR2l1bGlvIEJlbmV0dGkKCk9uIDEyLzE5LzI2IDM6NTkgUE0s
IEphbm5lIEhlaWtraW5lbiB3cm90ZToKPiBIaSBhbGwsCj4gCj4gSSB0cmllZCB0byBmaW5kIHdo
ZXJlIHRoZSBvcmlnaW5hbCBBUk0gbWFpbnRhaW5lcnMgbm93IGFyZS4gTWF0dGhldyBEdSAKPiBQ
dXkgc2VlbXMgdG8KPiB3b3JrIGluIGNvbXBhbnkgY2FsbGVkIEZpZWxkQUksIEkgd2FzIHRoaW5r
aW5nIHRvIHNlbmQgaGltIGVtYWlsIGFib3V0IAo+IHBvc3NpYmlsaXR5IHRvCj4gZ2V0IHRoZSBv
cmlnaW5hbCBwcm9qZWN0IGFjY2Vzc2libGUgYWdhaW4uCj4gCj4gSSBndWVzcyBJIGNvdWxkIGRv
IGF0IGxlYXN0IHNpbXBsZSBtYWludGVuYW5jZSB0YXNrcywgYnV0IGZpeGluZyAKPiBwb3NzaWJs
ZSBidWdzIGludm9sdmluZwo+IGhhbmQgd3JpdHRlbiBBUk0gYXNzZW1ibHkgY29kZSBtaWdodCBi
ZSB0b28gdGltZS1jb25zdW1pbmcgYXQgdGhlIAo+IG1vbWVudC4gSGVyZSdzCj4gb25lIGV4YW1w
bGUgb2YgYSBidWcgZml4aW5nIG9mIHdoaWNoIHdvdWxkIGJlIGEgc2ltcGxlIHRhc2s6Cj4gCj4g
aHR0cHM6Ly9naXRodWIuY29tL3Byb2plY3ROZTEwL05lMTAvaXNzdWVzLzE5NCA8aHR0cHM6Ly9n
aXRodWIuY29tLyAKPiBwcm9qZWN0TmUxMC9OZTEwL2lzc3Vlcy8xOTQ+Cj4gCj4gQlIsCj4gCj4g
SmFubmUgSGVpa2tpbmVuCj4gCj4gT24gU2F0LCBEZWMgMTksIDIwMjYgYXQgNDoyM+KAr1BNIEdp
dWxpbyBCZW5ldHRpIAo+IDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5lZXJpbmcuY29tIAo+
IDxtYWlsdG86Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4+IHdyb3RlOgo+
IAo+ICAgICBIaSBKYW5uZSwKPiAKPiAgICAgK0NjIGFsbCBtYWludGFpbmVycyhJIGhvcGUpIGFu
ZCBCdWlsZHJvb3QgTUwgdG9vLgo+IAo+ICAgICBJIGFkZCBvdGhlciAyIGNlbnRzIG1vcmU6IGhh
dmUgeW91IGNvbnNpZGVyZWQgdG8gdGFrZSBvdmVyIHRoZSBuZTEwCj4gICAgIHByb2plY3QgYW5k
IG1haW50YWluIGl0Pwo+IAo+ICAgICBUaGF0IHdheSBtYXliZSBtYWludGFpbmVycyBjb3VsZCBj
b25zaWRlciB0byByZS1hZGQgcGFja2FnZS4KPiAgICAgSnVzdCBhbiBpZGVhIGFuZCB0aGlzIGlz
IHdoYXQgSSBzZWUgb3V0c2lkZSB0aGVyZS4KPiAKPiAgICAgR2l1bGlvIEJlbmV0dGkKPiAKPj4g
ICAgIElsIGdpb3JubyAxOSBkaWMgMjAyNiwgYWxsZSBvcmUgMTQ6NTgsIEphbm5lIEhlaWtraW5l
bgo+PiAgICAgPGphbm5lLm0uaGVpa2tpbmVuQGdtYWlsLmNvbSA8bWFpbHRvOmphbm5lLm0uaGVp
a2tpbmVuQGdtYWlsLmNvbT4+Cj4+ICAgICBoYSBzY3JpdHRvOgo+Pgo+PiAgICAg77u/Cj4+ICAg
ICBIaSBhbGwsCj4+Cj4+ICAgICBJIG1hZGUgc2ltcGxlIHRlc3QgcHJvZ3JhbXMgd2hpY2ggdXNl
ZCBuZTEwIGFuZCBmZnR3M2YgdG8gY29tcHV0ZQo+PiAgICAgY29tcGxleCAxSyAzMiBiaXQgZmxv
YXQKPj4gICAgIEZGVCB3aXRoIGJvdGggbGlicmFyaWVzLiBTcGVlZHVwIG9mIG5lMTAgb3ZlciBm
ZnR3M2Ygd2FzIGFib3V0Cj4+ICAgICAyLjY1IHdpdGggbXkgWllOUS03MDIwCj4+ICAgICBiYXNl
ZCBTRFIgYm9hcmQuCj4+Cj4+ICAgICBOb3Qgb25seSBpcyBuZTEwIGZhc3RlciB0aGFuIGZmdHcz
ZiwgYnV0IGl0J3MgYWxzbyBmcmVlLgo+PiAgICAgQ29tbWVyY2lhbCBsaWNlbnNlIGZvciBGRlRX
MyBpcwo+PiAgICAgJDEyIDUwMC4gVGhvdWdoIG5lMTAgaXMgbGltaXRlZCB0byAzMiBiaXQgZmxv
YXRzLCB3aGljaCBpcyB1c3VhbGx5Cj4+ICAgICBub3QgYSBwcm9ibGVtLiBuZTEwCj4+ICAgICBh
bHNvIGhhcyAxNiBiaXQgYW5kIDMyIGJpdCBmaXhlZCBwb2ludHMgcm91dGluZXMgd2hpY2ggRkZU
VzMgZG9lcwo+PiAgICAgbm90IGhhdmUuCj4+Cj4+ICAgICBCUiwKPj4KPj4gICAgIEphbm5lIEhl
aWtraW5lbgo+Pgo+PiAgICAgT24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMTI6MzbigK9QTSBKYW5u
ZSBIZWlra2luZW4KPj4gICAgIDxqYW5uZS5tLmhlaWtraW5lbkBnbWFpbC5jb20gPG1haWx0bzpq
YW5uZS5tLmhlaWtraW5lbkBnbWFpbC5jb20+Pgo+PiAgICAgd3JvdGU6Cj4+Cj4+ICAgICAgICAg
SGkgR2l1bGlvIGFuZCBvdGhlcnMsCj4+Cj4+ICAgICAgICAgQWxsIHRob3NlIGJ1aWxkIGZhaWx1
cmVzIGxvb2sgbGlrZSB0aGUgQ01ha2UgNC54IHRoaW5nIEkgaGFkCj4+ICAgICAgICAgcmVwb3J0
ZWQgZGF5IGJlZm9yZSBuZTEwIHdhcwo+PiAgICAgICAgIHJlbW92ZWQ6Cj4+Cj4+ICAgICAgICAg
aHR0cHM6Ly9naXRsYWIuY29tL2J1aWxkcm9vdC5vcmcvYnVpbGRyb290Ly0vd29ya19pdGVtcy8y
MDIKPj4gICAgICAgICA8aHR0cHM6Ly9naXRsYWIuY29tL2J1aWxkcm9vdC5vcmcvYnVpbGRyb290
Ly0vd29ya19pdGVtcy8yMDI+Cj4+Cj4+ICAgICAgICAgQlIsCj4+Cj4+ICAgICAgICAgSmFubmUg
SGVpa2tpbmVuCj4+Cj4+ICAgICAgICAgT24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMTI6MDfigK9Q
TSBHaXVsaW8gQmVuZXR0aQo+PiAgICAgICAgIDxnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5l
ZXJpbmcuY29tCj4+ICAgICAgICAgPG1haWx0bzpnaXVsaW8uYmVuZXR0aUBiZW5ldHRpZW5naW5l
ZXJpbmcuY29tPj4gd3JvdGU6Cj4+Cj4+ICAgICAgICAgICAgIEhpIEphbm5lLAo+Pgo+PiAgICAg
ICAgICAgICBtYXliZSBJJ3ZlIG1pc3NlZCBzb21ldGhpbmcgYXJvdW5kLCBidXQgSSB0aGluayB5
b3UgY2FuCj4+ICAgICAgICAgICAgIGZpeCBhdXRvYnVpbGRlcgo+PiAgICAgICAgICAgICBmYWls
dXJlc1sxXSBhbmQgc28gcGFja2FnZSBjb3VsZCByZW1haW4uIFRoZSByZWFzb24gc3RhdGVkCj4+
ICAgICAgICAgICAgIGluIEJlcm5kCj4+ICAgICAgICAgICAgIHBhdGNoWzJdIGlzOgo+Pgo+PiAg
ICAgICAgICAgICBUaGlzIHVubWFpbnRhaW5lZCBwYWNrYWdlIGlzIHJlbW92ZWQgYmFzZWQgb24g
RmlvbmEncwo+PiAgICAgICAgICAgICBhbmFseXNpczoKPj4KPj4gICAgICAgICAgICAgIkNvbnNp
ZGVyaW5nIHRoZSBsYXN0IHVwc3RyZWFtIGNvbW1pdCB3YXMgMjAxOCwgbGFzdAo+PiAgICAgICAg
ICAgICB1cHN0cmVhbSByZWxlYXNlCj4+ICAgICAgICAgICAgIMKgIDIwMTUsIGFuZCBpdCdzIGEg
bGlicmFyeSBubyBvdGhlciBwYWNrYWdlcyBkZXBlbmQgb24sCj4+ICAgICAgICAgICAgIEknbSBp
bmNsaW5lZCB0bwo+PiAgICAgICAgICAgICDCoCBzYXk6IEp1c3QgcmVtb3ZlIGl0IGluc3RlYWQg
b2Ygd29ycnlpbmcgYWJvdXQgcGF0Y2hlcyEiCj4+Cj4+ICAgICAgICAgICAgIEl0IGlzIHVubWFu
dGFpbmVkIGFuZCBzbyBpdCBwcm9kdWNlcyB0aG9zZSBidWlsZAo+PiAgICAgICAgICAgICBmYWls
dXJlc1sxXSwgc28gb25jZQo+PiAgICAgICAgICAgICB5b3UgZml4IHRoZW0gcGFja2FnZSBzaG91
bGQgYmUgb2sgdG8gc3RheS4KPj4KPj4gICAgICAgICAgICAgWzFdOiBodHRwczovL2F1dG9idWls
ZC5idWlsZHJvb3QubmV0L2luZGV4LnBocD8KPj4gICAgICAgICAgICAgcmVhc29uPW5lMTAtJTI1
IDxodHRwczovL2F1dG9idWlsZC5idWlsZHJvb3QubmV0Lwo+PiAgICAgICAgICAgICBpbmRleC5w
aHA/cmVhc29uPW5lMTAtJTI1Pgo+PiAgICAgICAgICAgICBbMl06Cj4+ICAgICAgICAgICAgIGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2J1aWxkcm9vdC8yMDI2MTIxMzEwNDU0Ny43MTE0MS0xLQo+
PiAgICAgICAgICAgICBiZXJuZEBrdWhscy5uZXQvIDxodHRwczovL2xvcmUua2VybmVsLm9yZy8K
Pj4gICAgICAgICAgICAgYnVpbGRyb290LzIwMjYxMjEzMTA0NTQ3LjcxMTQxLTEtYmVybmRAa3Vo
bHMubmV0Lz4KPj4KPj4gICAgICAgICAgICAgQmVzdCByZWdhcmRzCj4+ICAgICAgICAgICAgIEdp
dWxpbyBCZW5ldHRpCj4+Cj4+ICAgICAgICAgICAgIE9uIDEyLzE5LzI2IDg6NDYgQU0sIEphbm5l
IEhlaWtraW5lbiB3cm90ZToKPj4gICAgICAgICAgICAgPiBIaSwKPj4gICAgICAgICAgICAgPgo+
PiAgICAgICAgICAgICA+IEknbSBmb3J3YXJkaW5nIHRoaXMgdG8geW91IHRocmVlIGJlY2F1c2Ug
eW91IHdlcmUKPj4gICAgICAgICAgICAgaW52b2x2ZWQgaW4gbWFpbGluZwo+PiAgICAgICAgICAg
ICA+IGxpc3QgZGlzY3Vzc2lvbgo+PiAgICAgICAgICAgICA+IGFib3V0IHRoaXMuCj4+ICAgICAg
ICAgICAgID4KPj4gICAgICAgICAgICAgPiBCUiwKPj4gICAgICAgICAgICAgPgo+PiAgICAgICAg
ICAgICA+IEphbm5lIEhlaWtraW5lbgo+PiAgICAgICAgICAgICA+Cj4+ICAgICAgICAgICAgID4g
LS0tLS0tLS0tLSBGb3J3YXJkZWQgbWVzc2FnZSAtLS0tLS0tLS0KPj4gICAgICAgICAgICAgPiBG
cm9tOiAqSmFubmUgSGVpa2tpbmVuKiA8amFubmUubS5oZWlra2luZW5AZ21haWwuY29tCj4+ICAg
ICAgICAgICAgIDxtYWlsdG86amFubmUubS5oZWlra2luZW5AZ21haWwuY29tPgo+PiAgICAgICAg
ICAgICA+IDxtYWlsdG86amFubmUubS5oZWlra2luZW5AZ21haWwuY29tCj4+ICAgICAgICAgICAg
IDxtYWlsdG86amFubmUubS5oZWlra2luZW5AZ21haWwuY29tPj4+Cj4+ICAgICAgICAgICAgID4g
RGF0ZTogRnJpLCBEZWMgMTgsIDIwMjYgYXQgNTozOOKAr1BNCj4+ICAgICAgICAgICAgID4gU3Vi
amVjdDogUmVtb3ZpbmcgbmUxMCBmcm9tIEJ1aWxkcm9vdAo+PiAgICAgICAgICAgICA+IFRvOiA8
YnVpbGRyb290QGJ1aWxkcm9vdC5vcmcKPj4gICAgICAgICAgICAgPG1haWx0bzpidWlsZHJvb3RA
YnVpbGRyb290Lm9yZz4KPj4gICAgICAgICAgICAgPG1haWx0bzpidWlsZHJvb3RAYnVpbGRyb290
Lm9yZwo+PiAgICAgICAgICAgICA8bWFpbHRvOmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPj4+Cj4+
ICAgICAgICAgICAgID4gQ2M6IDx0aG9tYXMucGV0YXp6b25pQGJvb3RsaW4uY29tCj4+ICAgICAg
ICAgICAgIDxtYWlsdG86dGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbT4KPj4gICAgICAgICAg
ICAgPiA8bWFpbHRvOnRob21hcy5wZXRhenpvbmlAYm9vdGxpbi5jb20KPj4gICAgICAgICAgICAg
PG1haWx0bzp0aG9tYXMucGV0YXp6b25pQGJvb3RsaW4uY29tPj4+LCA8YmVybmRAa3VobHMubmV0
Cj4+ICAgICAgICAgICAgIDxtYWlsdG86YmVybmRAa3VobHMubmV0Pgo+PiAgICAgICAgICAgICA+
IDxtYWlsdG86YmVybmRAa3VobHMubmV0IDxtYWlsdG86YmVybmRAa3VobHMubmV0Pj4+Cj4+ICAg
ICAgICAgICAgID4KPj4gICAgICAgICAgICAgPgo+PiAgICAgICAgICAgICA+IEhpLAo+PiAgICAg
ICAgICAgICA+Cj4+ICAgICAgICAgICAgID4gVG8gbWUgaXQgbG9va3MgbGlrZSByZW1vdmluZyBu
ZTEwIG1pZ2h0IGhhdmUgYmVlbiBhIG1pc3Rha2UuCj4+ICAgICAgICAgICAgID4KPj4gICAgICAg
ICAgICAgPiBodHRwczovL2dpdGxhYi5jb20vYnVpbGRyb290Lm9yZy9idWlsZHJvb3QvLS8KPj4g
ICAgICAgICAgICAgd29ya19pdGVtcy8yMDMgPGh0dHBzOi8vZ2l0bGFiLmNvbS9idWlsZHJvb3Qu
b3JnLwo+PiAgICAgICAgICAgICBidWlsZHJvb3QvLS93b3JrX2l0ZW1zLzIwMz4gPGh0dHBzOi8v
Cj4+ICAgICAgICAgICAgID4gZ2l0bGFiLmNvbS9idWlsZHJvb3Qub3JnL2J1aWxkcm9vdC8tL3dv
cmtfaXRlbXMvMjAzCj4+ICAgICAgICAgICAgIDxodHRwOi8vZ2l0bGFiLmNvbS9idWlsZHJvb3Qu
b3JnL2J1aWxkcm9vdC8tL3dvcmtfaXRlbXMvMjAzPj4KPj4gICAgICAgICAgICAgPgo+PiAgICAg
ICAgICAgICA+IElmIGl0IGNvbnRhaW5zIGhhbmQgb3B0aW1pemVkIHJvdXRpbmVzIHdoaWNoIHdv
cmssIGl0Cj4+ICAgICAgICAgICAgIGRvZXNuJ3QgcmVhbGx5Cj4+ICAgICAgICAgICAgID4gbmVl
ZCBhbnkgbWFpbnRlbmFuY2UKPj4gICAgICAgICAgICAgPiB0byBiZSB1c2VmdWwuCj4+ICAgICAg
ICAgICAgID4KPj4gICAgICAgICAgICAgPiBCUiwKPj4gICAgICAgICAgICAgPgo+PiAgICAgICAg
ICAgICA+IEphbm5lIEhlaWtraW5lbgo+PgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRy
b290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWls
ZHJvb3QK
