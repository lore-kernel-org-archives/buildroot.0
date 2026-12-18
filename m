Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613FB606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 21:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LDB8ByI2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 343D8823C6;
	Fri, 18 Dec 2026 21:19:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eV-hsqPvFBjH; Fri, 18 Dec 2026 21:19:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32318823CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628781;
	b=bY6ntqH5uY6C3NZ1i1LUUP8FuBy9FC/eSYXaB8gUc2/TgC/2I7ewAW2EYtarQssldxpS
	 x3dDhC1WuYjf2UrkzB9WbThCkiE2Rf7JuXOTWnLd+GfIxcdEiQVOwHgOgp7vaF6jUZ3PQ
	 ocqqQ2o3eHCLnpAepGCda0Y4hu3lX0zLWXqsqzfwiVA84eZZcHeHMQXRjLHaRQWo+Y67U
	 pXtqij+p6eZWhTYnWd89WbNSBe/SPrsKzRxv83n07KAMMtI3YixLACNqHXYlS+1fp2WOd
	 r/ej5VtjQCluRkF4hoCp9mDVSVYt2BoIBYsSx4J+IPAVWnCieO1AD9HTYVusbbnNL9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 In-Reply-To:References:Date:To:MIME-Version:Message-ID:User-Agent:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Qpqo4DJGslahDmEjCbP1wtvQwFSgc3tRAA7slBohkbU=;
	b=RSZHLwZmsgXryYjWwYwr/UhjFFsq+6Bziv6SyTdQt6u2bO0KuzrZ8tQsYROk2WeLVPre
	 7Lblxvoge8Y4d3YdMUJ67L3qyEm013eZI9oGUadH/JfNCUMGDeKldVppfjcJ5JA/tDzjT
	 3idEwsgHU9HU4hTDhc2lz7h8qyu7beu3C1CR5hMolb9O+WQ+87dPx4FDw8v4GGVEcHceO
	 XGOpNOhdZ6XU1nFKLAPVUhNTMuCrUA3stswZOCvDy70f4j/glMRE3lIkrrHDG3wIROT9s
	 pO5FRq2rscerTY2UwTYGvO14f7n/GEaaBw4YdEziEw62OV0s7/naEXEHZ9Z5HT1y84g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797628781;
	bh=Qpqo4DJGslahDmEjCbP1wtvQwFSgc3tRAA7slBohkbU=;
	h=In-Reply-To:References:Date:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=LDB8ByI2Be8eqDTDuieYDRyskxHrpcbL2JHjWRJ4FuHw7qFbI94kZLqSIQM74hw3R
	 q8v92hB7l8X05pNZywr/1938X0Fw2hxb1pAWzFy2uIdtakch5LIHXCKAWEDAXxezWg
	 9G5tdttPWnTpvu8VxVHBWXCTBh5+Ix+HeK9X4pYUE3HEbhXPL+orMXnbN6oANsdLNI
	 2bOBFUlM39bfSztj3C23yiKpQmj5E1Zp38pKUeqo4faIOyX8VMvh0Q/VR3VeM6BfoA
	 /YxTJeOTjiLcUwo7o9tsBF3juoPytYIm03c+JklegkJumXJmyS+cUi6n/IHPykATlE
	 ekwC/DkWRowAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32318823CB;
	Fri, 18 Dec 2026 21:19:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D0587F3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 21:19:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B64A3823CB
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 21:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PEJRVLfpTNHO for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 21:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A259E823C6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.201.24.99;
 helo=mail.heine.tech; envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [195.201.24.99])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A259E823C6
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 21:19:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPA id 3E3631814BD; Fri, 18 Dec 2026 22:19:33 +0100 (CET)
In-Reply-To: <54e47266-c597-405a-8c3b-9b0fc34bd265@bubu1.eu>
References: <20261215155757.737658-1-buildroot@heine.tech>
 <20261215155757.737658-4-buildroot@heine.tech>
 <54e47266-c597-405a-8c3b-9b0fc34bd265@bubu1.eu>
Date: Fri, 18 Dec 2026 22:19:32 +0100
To: "Marcus Hoffmann" <buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <bf98f0c0-00e5-d606-429d-8c5aed4b40af@heine.tech>
User-Agent: SOGoMail 5.12.14
X-Last-TLS-Session-Version: None
Subject: Re: [Buildroot] 
 =?utf-8?q?=5BPATCH_4/6=5D_package/boost=3A_bump_to_1?=
 =?utf-8?b?LjkzLjA=?=
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>,
 James Hilliard <james.hilliard1@gmail.com>, Simon Dawson <spdawson@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpZGF5LCBEZWNlbWJlciAxOCwgMjAyNiAxODo0MyBDRVQsIE1hcmN1cyBIb2ZmbWFubiA8
YnVpbGRyb290QGJ1YnUxLmV1PiB3cm90ZToKCj4gSGkgTWljaGFlbCwKPiAKPiB0aGlzIGlzIGdl
dHRpbmcgYW5ub3lpbmdseSBiaWcuIEJ1dCBhbGwgb2YgdGhpcyBuZWVkcyB0byBsaXZlIGluIHRo
ZSAKPiBzYW1lIHBhdGNoLCBzbyBubyB3YXkgYXJvdW5kIGl0LCBJIGd1ZXNzLgo+CmFncmVlZCwg
YnVtcGluZyBpbiBzbWFsbGVyIGluY3JlbWVudHMgY291bGQgaGF2ZSBtYWRlIHRoaXMgc2ltcGxl
ci4KQnV0IGl0IGlzIGhvdyBpdCBpcyBub3cuLi4KCj4gCj4gT24gMTIvMTUvMjYgMTY6NTcsIE1p
Y2hhZWwgTm9zdGhvZmYgdmlhIGJ1aWxkcm9vdCB3cm90ZToKPiA+IFJlbGVhc2Ugbm90ZXM6Cj4g
PiBodHRwczovL3d3dy5ib29zdC5vcmcvcmVsZWFzZXMvMS45My4wLwo+ID4gCj4gPiBVcGRhdGUg
dGhlIG1pbmltdW0gbGFuZ3VhZ2UgYW5kIGNvbXBpbGVyIHJlcXVpcmVtZW50czoKPiA+IAo+ID4g
LSBDKysxMTogR0NDIDQuOCBmb3IgY29tcG9uZW50cyB0aGF0IHJlcXVpcmUgQysrMTEuCj4gPiAg
ICAgICAgICAgQ2hhcmNvbnYsIExvY2FsZSwgYW5kIE5vd2lkZSByZXF1aXJlIEdDQyA1Lgo+ID4g
LSBDKysxNDogR3JhcGggcmVxdWlyZXMgR0NDIDUuCj4gPiAtIEMrKzE3OiBNYXRoIHJlcXVpcmVz
IEdDQyA5Lgo+ID4gLSBDKysyMDogQ29iYWx0IHJlcXVpcmVzIEdDQyAxMS4KPiA+IAo+ID4gUHJv
cGFnYXRlIHRoZXNlIHJlcXVpcmVtZW50cyB0byBjb21wb25lbnQgc2VsZWN0b3JzIGFuZCBjb25z
dW1lcnMuCj4gCj4gSSBtZXJnZWQgCj4gaHR0cHM6Ly9naXRsYWIuY29tL2J1aWxkcm9vdC5vcmcv
YnVpbGRyb290Ly0vY29tbWl0LzBkNjBiOWMwN2VmZGI3ZTg5N2RkNjI2ZjkxOTUyYWEzZTExY2Fk
ZDcgCj4gbm93LCBzbyBJIHRoaW5rIGl0IG5lZWRzIHRvIGJlIHJlYmFzZWQgZm9yIHRoYXQuCj4g
Cgp5ZXMgaW5kZWVkLiBBZGRpbmcgdGhlIGd1YXJkIHRvIHJlc2lwcm9jYXRlIHRvdGFsbHkgZG9l
c24ndCBtYWtlIHNlbnNlIGhlcmUgYXMKSSBkZWNpZGVkIHRvIG5vdCBhZGQgdGhlIGd1YXJkIHRv
IGJvb3N0LXN5c3RlbSBhcyBpdCBpcyBqdXN0IGEgQ01ha2UgVGFyZ2V0LiBUaGF0CndhcyBhIGxl
ZnRvdmVyIGZyb20gYSBwcmV2aW91cyBpdGVyYXRpb24uCgo+ID4gUGFzcyB0aGUgcmVxdWlyZWQg
bGFuZ3VhZ2UgbW9kZSB0byBCMiB3aGVuIHRoZSBjb21waWxlciBkZWZhdWx0IGlzCj4gPiB0b28g
b2xkLCBzbyBzZWxlY3RlZCBsaWJyYXJpZXMgYXJlIG5vdCBzaWxlbnRseSBza2lwcGVkLiBVc2Ug
QjIncwo+ID4gZGVmYXVsdCBJU08gZGlhbGVjdCBhbmQgcHJlc2VydmUgdGhlIGNvbXBpbGVyIGRl
ZmF1bHQgZm9yCj4gPiBDKyswMy1jb21wYXRpYmxlIHNlbGVjdGlvbnMuCj4gPiAKPiA+IEFkZCBu
ZXcgZGVwZW5kZW5jaWVzIChwYXJ0bHkgZHVlIHRvIHRoZSBCb29zdCBidWlsZCBzeXN0ZW0gcmV3
b3JrKToKPiA+IERhdGVUaW1lLCBDb250cmFjdCwgRmliZXIsIFByb2Nlc3MgYW5kIFRlc3QgbmVl
ZCBFeGNlcHRpb247Cj4gPiBHcmFwaCwgSW9zdHJlYW1zIGFuZCBNYXRoIG5lZWQgUmFuZG9tOwo+
ID4gSlNPTiBhbmQgTG9jYWxlIG5lZWQgQ2hhcmNvbnY7Cj4gPiBMb2NhbGUgYW5kIFNlcmlhbGl6
YXRpb24gbmVlZCBUaHJlYWQ7Cj4gPiBHcmFwaFBhcmFsbGVsIG5lZWRzIEZpbGVzeXN0ZW0gYW5k
IEdyYXBoOwo+ID4gTVBJIGFuZCBQeXRob24gbmVlZCBHcmFwaDsKPiA+IExvZyBhbmQgV2F2ZSBu
ZWVkIFNlcmlhbGl6YXRpb247Cj4gPiBUaHJlYWQgbmVlZHMgQXRvbWljLCBDb250YWluZXIsIERh
dGVUaW1lIGFuZCBFeGNlcHRpb24uCj4gPiBDb2JhbHQgbmVlZHMgQ29udGFpbmVyLCBDb250ZXh0
IGFuZCBEYXRlVGltZS4KPiA+IAo+ID4gQ29udGFpbmVyIGlzIG5vdyBoZWFkZXItb25seSBhbmQg
aW5zdGFsbHMgYSBDTWFrZSB0YXJnZXQuIFN5c3RlbQo+ID4gYWxzbyBjaGFuZ2VkIGl0cyBmYWxs
YmFjayB0byBhbiBpbnN0YWxsYWJsZSBDTWFrZSB0YXJnZXQuCj4gCj4gSSByZW1lbWJlciB0aGlz
IGJlaW5nIHBhcnQgb2YgdGhlIGRpc2N1c3Npb24geW91IHBvc3RlZCBsYXN0IHRpbWUsIGJ1dCAK
PiBjYW4geW91IGV4cGxhaW4gYWdhaW4gd2hhdCB0aGlzIG1lYW5zIGZvciB1cz8KPiAKCkNvbnRh
aW5lciBhbmQgU3lzdGVtIGFyZSBub3cgZnVsbHkgaGVhZGVyIG9ubHkuIFNvIHRoZSBzZWxlY3Rh
YmxlIHRhcmdldAppcyBpbiBwcmluY2lwbGUgbm90IG5lZWRlZCBhbnltb3JlLiAKCkhpc3Rvcnk6
IFN5c3RlbSBpcyBoZWFkZXItb25seSBzaW5jZSAxLjY5IGJ1dCBhIHN0dWIgbGlicmFyeSByZW1h
aW5lZCBmb3IKYmFja3dhcmRzIGNvbXBhdGliaWxpdHkgKG1lYW5pbmcgZGVwZW5kaW5nIHByb2dy
YW1zIHRoYXQgd2FudGVkIHRvCmxpbmsgYWdhaW5zdCBpdCkuIEluIEJvb3N0IDEuODkuMCB0aGlz
IHN0dWIgbGlicmFyeSB3YXMgZmluYWxseSBkcm9wcGVkLgpDYXVzaW5nIGEgbG90IG9mIGJyZWFr
YWdlIGluIGRlcGVuZGluZyBwcm9ncmFtcyB0aGF0IGhhZCBuZXZlciByZW1vdmVkCnRoYXQgZGVw
ZW5kZW5jeS4gVGhpcyB3YXMgbWFpbmx5IENNYWtlIGJhc2VkIGJ1aWxkcy4KU28gaW4gQm9vc3Qg
MS45MS4wIHRoZSB0YXJnZXQgd2FzIHJlLWFkZGVkIGFuZCBpdCBub3cgaW5zdGFsbHMganVzdCBh
CkNNYWtlIENvbmZpZy4gCgpGcm9tIHRoZSBjaGFuZ2Vsb2cgYXQgaHR0cHM6Ly93d3cuYm9vc3Qu
b3JnL3JlbGVhc2VzLzEuOTEuMC86IAoiQSBDTWFrZSBjb25maWcgZmlsZSBpcyBub3cgaW5zdGFs
bGVkLCBldmVuIHRob3VnaCB0aGUgbGlicmFyeSBpcyBoZWFkZXItb25seS4gVGhpcyBhdm9pZHMg
YnJlYWtpbmcgdGhpcmQtcGFydHkgQ01ha2VMaXN0cy50eHQgZmlsZXMgdGhhdCBjb250YWluIGZp
bmRfcGFja2FnZShCb29zdCBDT01QT05FTlRTIHN5c3RlbSDigKbigIspLiIKCldoYXQgZG9lcyB0
aGlzIG1lYW4gZm9yIGJ1aWxkcm9vdDogUHJvZ3JhbXMgdGhhdCBhY2tub3dsZWRnZWQgdGhlIGNo
YW5nZQppbiB0aGUgbGFzdCB5ZWFycyBhbmQgZG9uJ3QgbG9vayBmb3IgYm9vc3Qtc3lzdGVtIGFu
eW1vcmUgZG9uJ3QgbmVlZCB0aGlzCmRlcGVuZGVuY3kgYW55bW9yZS4gVGhlIGJvb3N0LXN5c3Rl
bSBoZWFkZXJzIGFyZSBpbnN0YWxsZWQgd2hlbiBzaW1wbHkKc2VsZWN0aW5nIEJPT1NULiAKUHJv
Z3JhbXMgdGhhdCBkaWRuJ3QgdXBkYXRlIHN0aWxsIG5lZWQgdGhpcyBkZXBlbmRlbmN5IGFzIHRo
ZWlyIGNvbmZpZ3VyZSBzdGVwCndpbGwgb3RoZXJ3aXNlIGZhaWwuClNvIHdoZW4gYSBwYWNrYWdl
IHNlbGVjdGluZyBCT09TVF9TWVNURU0gaXMgYnVtcGVkIGl0IHNob3VsZCBiZSBjaGVja2VkCmlm
IHRoZSBwcm9qZWN0IHVwZGF0ZWQgaXRzIGZpbmRfcGFja2FnZSBjbGF1c2UgaW4gdGhlIGxhdGVz
dCByZWxlYXNlLiBBbmQgaWYgaXQncyB0aGUKY2FzZSB0aGUgZGVwZW5kZW5jeSBzaG91bGQgYmUg
ZHJvcHBlZC4KCj4gPiBEcm9wCj4gPiB1cHN0cmVhbWVkIHBhdGNoZXMuCj4gPiAKPiA+IEFkZCBw
YXRjaGVzIGZpeGluZyB2YXJpb3VzIGJ1aWxkIGVycm9ycy4KPiA+IAo+ID4gU2lnbmVkLW9mZi1i
eTogTWljaGFlbCBOb3N0aG9mZiA8YnVpbGRyb290QGhlaW5lLnRlY2g+Cj4gPiBBc3Npc3RlZC1i
eTogR2l0aHViIENvcGlsb3QKPiA+IC0tLQo+IEkgZ290IGEgdGVzdCBmYWlsdXJlIGluIHRoZSBi
b29zdCBweXRob24gdGVzdCBlYXJsaWVyLCBidXQgSSBhbHNvIGRpZCAKPiBzb21lIHJlYmFzZWQg
YW5kIGhvcHBpbmcgYXJvdW5kIGJyYW5jaGVzLCBzbyB0aGlzIGlzIHBvdGVudGlhbGx5IGFuIAo+
IGFydGlmYWN0IG9uIG15IHNpZGUsIGJ1dCBtYXliZSB5b3UgY2FuIHNlZSB3aGF0J3MgZ29pbmcg
d3Jvbmc/Cj4gCj4gICAgQ01ha2UgRXJyb3IgYXQgCj4gL2hvbWUvYnVidS9wcm9qZWN0cy9vc3Mv
YnVpbGRyb290L3Rlc3Qtb3V0L1Rlc3RCb29zdFB5dGhvbi9ob3N0L2FybS1idWlsZHJvb3QtbGlu
dXgtZ251ZWFiaWhmL3N5c3Jvb3QvdXNyL2xpYi9jbWFrZS9Cb29zdC0xLjkzLjAvQm9vc3RDb25m
aWcuY21ha2U6MTI2IAo+IChmaW5kX3BhY2thZ2UpOgo+ICAgICAgQ291bGQgbm90IGZpbmQgYSBw
YWNrYWdlIGNvbmZpZ3VyYXRpb24gZmlsZSBwcm92aWRlZCBieQo+ICAgICAgImJvb3N0X3VuaXRf
dGVzdF9mcmFtZXdvcmsiIChyZXF1ZXN0ZWQgdmVyc2lvbiAxLjkzLjApIHdpdGggYW55IG9mIHRo
ZQo+ICAgICAgZm9sbG93aW5nIG5hbWVzOgo+IAo+ICAgICAgICBib29zdF91bml0X3Rlc3RfZnJh
bWV3b3JrLmNwcwo+ICAgICAgICBib29zdF91bml0X3Rlc3RfZnJhbWV3b3JrQ29uZmlnLmNtYWtl
Cj4gICAgICAgIGJvb3N0X3VuaXRfdGVzdF9mcmFtZXdvcmstY29uZmlnLmNtYWtlCj4gCj4gICAg
ICBBZGQgdGhlIGluc3RhbGxhdGlvbiBwcmVmaXggb2YgImJvb3N0X3VuaXRfdGVzdF9mcmFtZXdv
cmsiIHRvCj4gICAgICBDTUFLRV9QUkVGSVhfUEFUSCBvciBzZXQgImJvb3N0X3VuaXRfdGVzdF9m
cmFtZXdvcmtfRElSIiB0byBhIGRpcmVjdG9yeQo+ICAgICAgY29udGFpbmluZyBvbmUgb2YgdGhl
IGFib3ZlIGZpbGVzLiAgSWYgImJvb3N0X3VuaXRfdGVzdF9mcmFtZXdvcmsiIAo+IHByb3ZpZGVz
Cj4gICAgICBhIHNlcGFyYXRlIGRldmVsb3BtZW50IHBhY2thZ2Ugb3IgU0RLLCBiZSBzdXJlIGl0
IGhhcyBiZWVuIGluc3RhbGxlZC4KPiAgICBDYWxsIFN0YWNrIChtb3N0IHJlY2VudCBjYWxsIGZp
cnN0KToKPiAgIAo+IC9ob21lL2J1YnUvcHJvamVjdHMvb3NzL2J1aWxkcm9vdC90ZXN0LW91dC9U
ZXN0Qm9vc3RQeXRob24vaG9zdC9hcm0tYnVpbGRyb290LWxpbnV4LWdudWVhYmloZi9zeXNyb290
L3Vzci9saWIvY21ha2UvQm9vc3QtMS45My4wL0Jvb3N0Q29uZmlnLmNtYWtlOjM3OSAKPiAoYm9v
c3RfZmluZF9jb21wb25lbnQpCj4gICAgICBDTWFrZUxpc3RzLnR4dDoxMDAgKGZpbmRfcGFja2Fn
ZSkKPiAKCkFoLCBJIG1pc3NlZCB0byBpbnRlZ3JhdGluZyB0aGUgY2hhbmdlIHRvIHRoZSB0ZXN0
cyB3aGljaCB0YWtlcyBjYXJlIG9mIHRoZQphZGRlZCBkZXBlbmRlbmNpZXMgdGhhdCBhZGQgYWRk
aXRpb25hbCB0ZXN0cyB3aGljaCByZWx5IG9uIGJvb3N0LXVuaXQtdGVzdC4KCgpJJ2xsIHByZXBh
cmUgYSB2Mi4KCnJlZ2FyZHMsCk1pY2hhZWwKCgo+IEJlc3QsCj4gTWFyY3VzCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBs
aXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
