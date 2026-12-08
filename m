Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02236606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eOqO/jJ3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60DF140872;
	Tue,  8 Dec 2026 20:51:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u044jYx0H_RX; Tue,  8 Dec 2026 20:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D511E405AC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796763073;
	b=OCF10v867/lGYJAvX+yZy1/7zbg0Df5PrSEBbz+XZkGIGjtNEYNAdO634WHWhbBpFoSQ
	 R6BLjkWQ0isvv7DOlT7b79N8KI0i1MJvnRV6MkljTxPAYkPhFe4FKDtCS+z7FY7XiUIp+
	 wt7EQwQzL4ApcpN5EaHgIEu2cLSNV3CfuCMY6HUqccKdffp9wfYJmtk/56uo8YEWn8r8r
	 /3QkobKeTMuGtQ9K/nFOKDZToTC4eDVDBN7J0L/K6qm9dAxLF04n0eOe1X/qMunXgv9g5
	 zsPTcCrlVJHg5hgmrtMitewrXq6F20QaHxoNuJU2z5uvX/HAuZZPx5tlzuSBQeKS8bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796763073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-Id:Mime-Version:Date:In-Reply-To:Cc:To:References:X-Mailer:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Errors-To:Sender;
	bh=9yfBnHHGY+SBBM0n9zdK3IHI2aMeodG32UR+xn0ZpgQ=;
	b=A0kXJ6NEc4igR9cPgcgXD6i5hVI84M27n01Ekst+cPe+nQ4wn5Kv3Gstjy9WSrgjNbX+
	 BdY9bMn2UYJyMNzVhUu6x2NyNknTTCtwvaiBIKjBGZIBbSVP5oc5iGerUSyqe/Kh8WMO+
	 P+JlKxKmZsnmeeQ9P6UX96d8CE8PZCMVUdZ2NNQOzI056KkdbYSUmWwrG/CA07gNJxapl
	 A6UP+/isdkcwCP5zZZOzZvak70cDwl96A27yCE6p/w5rhHpZ+4Ym9Y5HvK/Iw0TnVydsU
	 ZWdgNyLEPI72QKMXiATvJt43EGWZ49PpLvw6E9xQt8OVg143A3/oopvWLubErKIpYMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796763072;
	bh=9yfBnHHGY+SBBM0n9zdK3IHI2aMeodG32UR+xn0ZpgQ=;
	h=Date:In-Reply-To:Cc:To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eOqO/jJ3Nz1fToKJyIobDHNCWaDqY0CT6wrM2E5Nb1F6okB5FmUMPyLfMPR+V7WFO
	 L2h5rXlJfcYnldpEfDZ9HQbfMvtNMYt/1orUQR26NFaun1ExdJ6VV1r2RZRhMT8LHO
	 WtxG+WUro5AcCppblfVCfC2jcjpZPbiiU/1JvWzg3+CBMPqItD8FWQUMTlnqs9+Mzh
	 wYBZO5gnlpdqyvCisgZ8ZLbZFIPIq6IonY5aaTDpzfTOlRqp5TloNf0ntCdAv6Xzjc
	 G2ALHSigRXOhNGSp2JiaXD9OULS2dOtfSM36uhTys6PvxA0ckZnjWdV7lu9DAscyL3
	 9qfUjaGGICwzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D511E405AC;
	Tue,  8 Dec 2026 20:51:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 90DE518CC
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:51:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 76CE260A8D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uB7n0pD4lncv for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A003605D1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A003605D1
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:51:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CD8411814BE; Tue, 08 Dec 2026 21:51:03 +0100 (CET)
Message-Id: <A0173345-40CD-4A7E-B8D3-B350C82D0825@heine.tech>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Date: Tue, 8 Dec 2026 21:50:53 +0100
In-Reply-To: <0eeb27bb-33cc-42a9-847a-5a199e19ad87@bubu1.eu>
Cc: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
To: Marcus Hoffmann <buildroot@bubu1.eu>
References: <20261122221014.3945599-1-bernd@kuhls.net>
 <20261122221014.3945599-2-bernd@kuhls.net>
 <0eeb27bb-33cc-42a9-847a-5a199e19ad87@bubu1.eu>
X-Mailer: Apple Mail (2.3826.700.81.1.11)
X-Last-TLS-Session-Version: TLSv1.2
Subject: Re: [Buildroot] [PATCH 01/20] package/boost: program_options needs
 container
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
Content-Type: multipart/mixed; boundary="===============0054842296314346328=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============0054842296314346328==
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_CD0D8F5F-902C-40F0-BFEA-9CB708A888B1"


--Apple-Mail=_CD0D8F5F-902C-40F0-BFEA-9CB708A888B1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi guys,

> On 8. Dec 2026, at 21:12, Marcus Hoffmann <buildroot@bubu1.eu> wrote:
>=20
> Hi Bernd, Michael, Thomas,
>=20
> On 11/22/26 23:09, Bernd Kuhls wrote:
>> From: Michael Nosthoff <buildroot@heine.tech>
>> As of Boost 1.83.0 which is currently in Buildroot, there is no
>> visible impact if this dependency is missing, but as we're about to
>> bump to 1.92.0 this missed dependency would be causing
>> problems.=20
>=20
> This was very unclear in the commit message, so I spent some time =
digging. I'm not entirely sure we should apply this though. There's a =
pretty straightforward alternative, but from a maintenance perspective =
we'd have to report this upstream somehow, so the situation could =
eventually be improved.
>=20
> What's going on:
>=20
> boost x.y added inter-library dependency data but doesn't distinguish =
between header-only and link time dependencies. The actual dependency =
that this patch touches is program_options -> lexical_cast (a header =
only library) -> container (but using it as a header-only lib). (This =
header-only dependency was already there in the version we currently =
have, just not encoded into boosts build system at that version.)
>=20
> So there's no real symbol dependency on anything from 'container' but =
boosts build system still forces this dependency. It gets pulled into =
the build and into the linking stage, so even at runtime this dependency =
is now present (DT_NEEDED) even though it's never used.
>=20
> This is annoying because I think it's the cause for most of the new =
selects this series adds, in that they are all bogus deps that just add =
build time and to roofs size without ever being actually needed.
>=20
> So an alternative to this patch is actually carrying the following =
local dependency override patch:
>=20
>   --- a/libs/lexical_cast/build.jam
>   +++ b/libs/lexical_cast/build.jam
>   @@ -7,7 +7,6 @@
>=20
>    constant boost_dependencies :
>        /boost/config//boost_config
>   -    /boost/container//boost_container
>        /boost/core//boost_core
>        /boost/throw_exception//boost_throw_exception ;
>=20
> Actually maintaining that for the future will probably be annoying =
though. :-/
>=20
> Thoughts about this? I think I'd conceptually prefer that over adding =
bogus runtime + build time dependencies. Does anyone want to take this =
to boost upstream?

I already went through multiple stages of trying to solve it. Below I =
attached a conversation I had with pdimov and grafikrobot on the Boost =
Slack [0]. They are the main guys involved with the boost build system. =
In summary they say it might be solvable but it is not worth the work =
and no known build system solves this atm.


I tried to come up with different ways to get a proper dependency tree =
of boost. It is a nightmare. Every time I thought I had it complete it =
turned out, that when you use another target architecture the =
dependencies change slightly. (I will try to find the example I had).

My point of view is now, I guess, the opposite of yours: If we ever want =
to get the boost package into a maintainable state again we should get =
rid of the interdependencies inside the package and remove the guard in =
the .mk file that checks for libs installed without selecting it. It=E2=80=
=99s just not feasible for us to maintain this. Yes, boost will become =
bigger. But frankly, when boost is used you usually don=E2=80=99t work =
under memory constraints.

Of course maybe someone can come up with a proper script that can keep =
this dependency tree maintainable. I failed, even with the use of AI =
(which in my eyes could be a good help to cover the chore of going =
through all the possible build configurations).

So this is where I am atm. If you see any other feasible way going =
forward I=E2=80=99m open for ideas.

Regards,
Michael

(P.S. there is also the approach of a post-build script proposed by Yann =
last year somewhere in patchwork)

[0] Chat Excerpt: (sorry for the bad formatting, slack is awful=E2=80=A6)

Michael Nosthoff  [6:09 PM]
I'm currently in the process of bumping the boost package in buildroot. =
Since it=E2=80=99s embedded we have a focus on size and thus only want =
to build what is needed.

In the recent releases multiple interdependencies have been added and =
i=E2=80=99m not sure if it's intentional. Most prominently I noticed =
that date-time is now build by e.g., thread. Afaik date-time is =
header-only and the stub library is only for backward compatibility.

Other example is program_options is now building container which it =
didn=E2=80=99t before while the library is basically frozen since years.=20=


Anybody know if this happened intentionally or if this is fallout from =
the dependency rework?

pdimov=20
[6:11 PM]it's a fallout from the fact that dependencies are now tracked =
through header-only libraries as well
[6:11 PM]so if you have program_options -> something header only -> =
container, the indirect dependency is now seen and respected
[6:12 PM]container will become header-only in the next release though.

Michael Nosthoff  [6:26 PM]
So I assume program_options is using some parts from container (maybe =
even indirectly) that are already header-only but due to the new =
dependencies it now also pulls in the library, right?
Same for date-time.

So the new dependency system is not able to differentiate between these =
cases?

grafikrobot  [6:31 PM]
Correct. The build system is not able to see a difference.

pdimov  [6:31 PM]
no dependency system is able to differentiate between the header-only =
part and the compiled part of a single library :slightly_smiling_face:

grafikrobot  [6:32 PM]
No existing dependency system. :slightly_smiling_face:
[6:32 PM]Theoretically possible. Practically questionable.

Michael Nosthoff  [6:48 PM]
But this means we could probably purge the non-needed libraries =
afterwards and it should still work. Nevertheless not the nicest =
solution=E2=80=A6 :thinking_face:

grafikrobot  [6:52 PM]
Yes. Key word being "non-needed". As that depends on the particular use =
case. Only the person/software doing the using can tell if only part of =
a "library" is needed, to the point of not needing the library binaries.

pdimov  [6:54 PM]
it's impossible to tell in general whether program_options really needs =
the compiled container or not

Michael Nosthoff  [7:11 PM]
It seems to have never created issues in the past. But yeah, you can't =
really be sure.
For date-time it should be safe. But it's probably too much effort for =
saving a few bytes.

grisumbras  [7:35 PM]
Some libraries started experimenting with having several targets
[7:37 PM]So, you'd have a target for header-only consumption and a =
target for binary consumption
[7:40 PM]You can also use the b2 feature <use> which only adds the =
dependency's usage requirements without adding it as a source. The =
dependency still would have to be built, but won't be installed.


>=20
> > [...]
>=20
> Best,
> Marcus


--Apple-Mail=_CD0D8F5F-902C-40F0-BFEA-9CB708A888B1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; =
charset=3Dutf-8"></head><body style=3D"overflow-wrap: break-word; =
-webkit-nbsp-mode: space; line-break: after-white-space;">Hi guys,<br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On 8. Dec 2026, at 21:12, Marcus Hoffmann =
&lt;buildroot@bubu1.eu&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div>Hi Bernd, Michael, =
Thomas,<br><br>On 11/22/26 23:09, Bernd Kuhls wrote:<br><blockquote =
type=3D"cite">From: Michael Nosthoff &lt;buildroot@heine.tech&gt;<br>As =
of Boost 1.83.0 which is currently in Buildroot, there is no<br>visible =
impact if this dependency is missing, but as we're about to<br>bump to =
1.92.0 this missed dependency would be =
causing<br>problems.&nbsp;<br></blockquote><br>This was very unclear in =
the commit message, so I spent some time digging. I'm not entirely sure =
we should apply this though. There's a pretty straightforward =
alternative, but from a maintenance perspective we'd have to report this =
upstream somehow, so the situation could eventually be =
improved.<br><br>What's going on:<br><br>boost x.y added inter-library =
dependency data but doesn't distinguish between header-only and link =
time dependencies. The actual dependency that this patch touches is =
program_options -&gt; lexical_cast (a header only library) -&gt; =
container (but using it as a header-only lib). (This header-only =
dependency was already there in the version we currently have, just not =
encoded into boosts build system at that version.)<br><br>So there's no =
real symbol dependency on anything from 'container' but boosts build =
system still forces this dependency. It gets pulled into the build and =
into the linking stage, so even at runtime this dependency is now =
present (DT_NEEDED) even though it's never used.<br><br>This is annoying =
because I think it's the cause for most of the new selects this series =
adds, in that they are all bogus deps that just add build time and to =
roofs size without ever being actually needed.<br><br>So an alternative =
to this patch is actually carrying the following local dependency =
override patch:<br><br>&nbsp;&nbsp;--- =
a/libs/lexical_cast/build.jam<br>&nbsp;&nbsp;+++ =
b/libs/lexical_cast/build.jam<br>&nbsp;&nbsp;@@ -7,7 +7,6 =
@@<br><br>&nbsp;&nbsp;&nbsp;constant boost_dependencies =
:<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/boost/config//boost_config=
<br>&nbsp;&nbsp;- =
&nbsp;&nbsp;&nbsp;/boost/container//boost_container<br>&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;/boost/core//boost_core<br>&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;/boost/throw_exception//boost_throw_exception =
;<br><br>Actually maintaining that for the future will probably be =
annoying though. :-/<br><br>Thoughts about this? I think I'd =
conceptually prefer that over adding bogus runtime + build time =
dependencies. Does anyone want to take this to boost =
upstream?<br></div></blockquote><div><br></div><div>I already went =
through multiple stages of trying to solve it. Below I attached a =
conversation I had with pdimov and grafikrobot on the Boost Slack [0]. =
They are the main guys involved with the boost build system. In summary =
they say it might be solvable but it is not worth the work and no known =
build system solves this atm.</div><div><br></div><div><br></div><div>I =
tried to come up with different ways to get a proper dependency tree of =
boost. It is a nightmare. Every time I thought I had it complete it =
turned out, that when you use another target architecture the =
dependencies change slightly. (I will try to find the example I =
had).</div><div><br></div><div>My point of view is now, I guess, the =
opposite of yours: If we ever want to get the boost package into a =
maintainable state again we should get rid of the interdependencies =
inside the package and remove the guard in the .mk file that checks for =
libs installed without selecting it. It=E2=80=99s just not feasible for =
us to maintain this. Yes, boost will become bigger. But frankly, when =
boost is used you usually don=E2=80=99t work under memory =
constraints.</div><div><br></div><div>Of course maybe someone can come =
up with a proper script that can keep this dependency tree maintainable. =
I failed, even with the use of AI (which in my eyes could be a good help =
to cover the chore of going through all the possible build =
configurations).</div><div><br></div><div>So this is where I am atm. If =
you see any other feasible way going forward I=E2=80=99m open for =
ideas.</div><div><br></div><div>Regards,</div><div>Michael</div><div><br><=
/div><div>(P.S. there is also the approach of a post-build script =
proposed by Yann last year somewhere in =
patchwork)</div><div><br></div><div>[0] Chat Excerpt: (sorry for the bad =
formatting, slack is awful=E2=80=A6)</div><div><br></div><div><div =
style=3D"color: rgb(54, 54, 54); background-color: rgb(255, 255, 255); =
font-family: Menlo, Monaco, &quot;Courier New&quot;, monospace; =
line-height: 18px; white-space: pre;"><div>Michael =
Nosthoff&nbsp;&nbsp;[6:09 PM]</div><div>I'm currently in the process of =
bumping the boost package in buildroot. Since it=E2=80=99s embedded we =
have a focus on size and thus only want to build what is =
needed.</div><br><div>In the recent releases multiple interdependencies =
have been added and i=E2=80=99m not sure if it's intentional. Most =
prominently I noticed that date-time is now build by e.g., thread. Afaik =
date-time is header-only and the stub library is only for backward =
compatibility.</div><br><div>Other example is program_options is now =
building container which it didn=E2=80=99t before while the library is =
basically frozen since years. </div><br><div>Anybody know if this =
happened intentionally or if this is fallout from the dependency =
rework?</div><br><div>pdimov&nbsp;</div><div>[6:11 PM]it's a fallout =
from the fact that dependencies are now tracked through header-only =
libraries as well</div><div>[6:11 PM]so if you have program_options =
-&gt; something header only -&gt; container, the indirect dependency is =
now seen and respected</div><div>[6:12 PM]container will become =
header-only in the next release though.</div><br><div>Michael =
Nosthoff&nbsp;&nbsp;[6:26 PM]</div><div>So I assume program_options is =
using some parts from container (maybe even indirectly) that are already =
header-only but due to the new dependencies it now also pulls in the =
library, right?</div><div>Same for date-time.</div><br><div>So the new =
dependency system is not able to differentiate between these =
cases?</div><br><div>grafikrobot&nbsp;&nbsp;[6:31 PM]</div><div>Correct. =
The build system is not able to see a =
difference.</div><br><div>pdimov&nbsp;&nbsp;[6:31 PM]</div><div>no =
dependency system is able to differentiate between the header-only part =
and the compiled part of a single library =
:slightly_smiling_face:</div><br><div>grafikrobot&nbsp;&nbsp;[6:32 =
PM]</div><div>No existing dependency system. =
:slightly_smiling_face:</div><div>[6:32 PM]Theoretically possible. =
Practically questionable.</div><br><div>Michael =
Nosthoff&nbsp;&nbsp;[6:48 PM]</div><div>But this means we could probably =
purge the non-needed libraries afterwards and it should still work. =
Nevertheless not the nicest solution=E2=80=A6 =
:thinking_face:</div><br><div>grafikrobot&nbsp;&nbsp;[6:52 =
PM]</div><div>Yes. Key word being "non-needed". As that depends on the =
particular use case. Only the person/software doing the using can tell =
if only part of a "library" is needed, to the point of not needing the =
library binaries.</div><br><div>pdimov&nbsp;&nbsp;[6:54 =
PM]</div><div>it's impossible to tell in general whether program_options =
really needs the compiled container or not</div><br><div>Michael =
Nosthoff&nbsp;&nbsp;[7:11 PM]</div><div>It seems to have never created =
issues in the past. But yeah, you can't really be sure.</div><div>For =
date-time it should be safe. But it's probably too much effort for =
saving a few bytes.</div><br><div>grisumbras&nbsp;&nbsp;[7:35 =
PM]</div><div>Some libraries started experimenting with having several =
targets</div><div>[7:37 PM]So, you'd have a target for header-only =
consumption and a target for binary consumption</div><div>[7:40 PM]You =
can also use the b2 feature <span style=3D"color: rgb(159, 159, =
159);">&lt;</span><span style=3D"color: rgb(63, 151, =
223);">use</span><span style=3D"color: rgb(159, 159, 159);">&gt;</span> =
which only adds the dependency's usage requirements without adding it as =
a source. The dependency still would have to be built, but won't be =
installed.</div></div></div><div><br></div><br><blockquote =
type=3D"cite"><br>&gt; =
[...]<br><br>Best,<br>Marcus<br></blockquote></div><br =
class=3D"Apple-interchange-newline" style=3D"caret-color: rgb(0, 0, 0); =
color: rgb(0, 0, 0);"></body></html>=

--Apple-Mail=_CD0D8F5F-902C-40F0-BFEA-9CB708A888B1--

--===============0054842296314346328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============0054842296314346328==--
